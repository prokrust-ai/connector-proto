#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

if [ "$#" -eq 0 ]; then set -- schema rust; fi
for check do
    case "$check" in
        schema)
            buf format --diff --exit-code
            buf lint
            python3 scripts/check-reference.py
            ;;
        rust)
            cargo fmt --all --check
            cargo clippy --workspace --all-targets --locked -- -D warnings
            cargo test --workspace --locked
            ;;
        *) echo "Unknown check $check" >&2; exit 2 ;;
    esac
done
