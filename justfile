default:
    @just --list

build:
    cargo build --locked --release --bin shazam-cli
    mkdir -p bin
    cp target/release/shazam-cli bin/shazam-cli

run *args:
    cargo run --locked -- {{args}}

run-ai *args:
    AGENT=1 cargo run --locked -- {{args}}

test:
    cargo test --locked --all-targets

fmt:
    cargo fmt --package shazam-cli

fmt-check:
    cargo fmt --package shazam-cli -- --check

lint:
    cargo clippy --locked --all-targets -- -D warnings

coverage:
    cargo llvm-cov --locked --all-targets --ignore-filename-regex '(^|/)(tests|scripts)/' --fail-under-lines 90 --fail-under-functions 90

check: fmt-check lint test coverage
