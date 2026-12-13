#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

buf format --diff --exit-code
buf lint
buf build
python3 scripts/check-reference.py
cargo fmt --all --check
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo test --workspace --locked
