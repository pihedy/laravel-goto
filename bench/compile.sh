#!/usr/bin/env bash
# bench/compile.sh LANG - build the Go or Rust contender into bench/bin/.
set -euo pipefail
mkdir -p bench/bin
case "$1" in
    go)   cd bench && CGO_ENABLED=0 go build -ldflags='-s -w' -o bin/users-go users.go ;;
    rust) rustc -C opt-level=3 -C strip=symbols -o bench/bin/users-rs bench/users.rs ;;
esac
