#!/usr/bin/env bash
# bench/run.sh - GET /users, one process per request, like CGI.
# Runs inside the official php:8.3-cli image, so PHP plays at home.
set -euo pipefail
# Run from a copy inside the container: bind mounts on Windows and macOS
# would otherwise benchmark the file sharing, not the languages.
rm -rf /tmp/bench && mkdir -p /tmp/bench && cp -r build resources database bench .env /tmp/bench/ 2>/dev/null; mkdir -p /tmp/bench/storage/logs; cd /tmp/bench
N="${1:-500}"
export REQUEST_METHOD=GET REQUEST_URI=/users DB_DATABASE=database/data

run() {  # run LABEL CMD... -> prints "LABEL ms_per_request"
    local label="$1"; shift
    "$@" >/dev/null 2>&1                       # warm the page cache
    local t0 t1; t0=$(date +%s%N)
    for ((i = 0; i < N; i++)); do "$@" >/dev/null 2>&1; done
    t1=$(date +%s%N)
    awk -v l="$label" -v ns=$((t1 - t0)) -v n="$N" 'BEGIN { printf "%s\t%.2f\t%.0f\n", l, ns / n / 1e6, n / (ns / 1e9) }'
}

basic="$(run basic ./build/app)"
php="$(run php php -n bench/users.php)"
php_opc="$(run php-opcache php -d opcache.enable_cli=1 bench/users.php)"

awk -F'\t' -v n="$N" -v bsize="$(stat -c %s build/app)" -v psize="$(stat -L -c %s "$(command -v php)")" \
    -v pv="$(php -r 'echo PHP_VERSION;')" -v lines="$(grep -c . build/APP.bas)" '
    { ms[$1] = $2; rps[$1] = $3 }
    END {
        printf "\n  GET /users, %d requests, one process per request (CGI-style)\n\n", n
        printf "  %-28s %10s %10s\n", "", "ms/request", "req/sec"
        printf "  %-28s %10.2f %10d\n", "Laravel for BASIC", ms["basic"], rps["basic"]
        printf "  %-28s %10.2f %10d\n", "Plain PHP " pv, ms["php"], rps["php"]
        printf "  %-28s %10.2f %10d\n", "Plain PHP " pv " + OPcache", ms["php-opcache"], rps["php-opcache"]
        printf "\n  BASIC is %.1fx faster than PHP.\n", ms["php"] / ms["basic"]
        printf "  build/app is %d KB. The PHP interpreter alone is %d KB (%dx larger).\n", bsize / 1024, psize / 1024, psize / bsize
        printf "  The whole framework and app is one program of %d lines.\n\n  READY.\n\n", lines
    }' <<<"$basic"$'\n'"$php"$'\n'"$php_opc"
