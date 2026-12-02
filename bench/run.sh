#!/usr/bin/env bash
# bench/run.sh - GET /users, one process per request, like CGI.
# Runs inside the official php:8.3-cli image, so PHP plays at home.
# Go and Rust are compiled beforehand by bench/compile.sh.
set -euo pipefail
N="${1:-500}"

# Run from a copy inside the container: bind mounts on Windows and macOS
# would otherwise benchmark the file sharing, not the languages.
rm -rf /tmp/bench && mkdir -p /tmp/bench/storage/logs
cp -r build resources database bench .env /tmp/bench/ 2>/dev/null || true
cd /tmp/bench
chmod +x build/app bench/bin/*
export REQUEST_METHOD=GET REQUEST_URI=/users DB_DATABASE=database/data

run() {  # run LABEL SIZE CMD... -> "LABEL<TAB>ms<TAB>req/s<TAB>bytes"
    local label="$1" size="$2"; shift 2
    "$@" >/dev/null 2>&1                       # warm the page cache
    local t0 t1; t0=$(date +%s%N)
    for ((i = 0; i < N; i++)); do "$@" >/dev/null 2>&1; done
    t1=$(date +%s%N)
    awk -v l="$label" -v s="$size" -v ns=$((t1 - t0)) -v n="$N" \
        'BEGIN { printf "%s\t%.2f\t%.0f\t%d\n", l, ns / n / 1e6, n / (ns / 1e9), s }'
}

php_size="$(stat -L -c %s "$(command -v php)")"
pv="$(php -r 'echo PHP_VERSION;')"
{
    run "Laravel for BASIC"          "$(stat -c %s build/app)"        ./build/app
    run "Rust (rustc -O)"            "$(stat -c %s bench/bin/users-rs)" ./bench/bin/users-rs
    run "Go"                         "$(stat -c %s bench/bin/users-go)" ./bench/bin/users-go
    run "Plain PHP $pv"              "$php_size" php -n bench/users.php
    run "Plain PHP $pv + OPcache"    "$php_size" php -d opcache.enable_cli=1 bench/users.php
} | sort -t$'\t' -k2,2n | awk -F'\t' -v n="$N" '
    BEGIN { printf "\n  GET /users, %d requests, one process per request (CGI-style)\n\n", n
            printf "  %-30s %10s %10s %10s\n", "", "ms/request", "req/sec", "size" }
    { printf "  %-30s %10.2f %10d %7d KB\n", $1, $2, $3, $4 / 1024 }
    END { printf "\n  READY.\n\n" }'
