run:
  nix run

build:
  nix build

check: format lint test

nice: format lint

format: format-rust

lint: lint-rust

test: test-rust

format-rust:
  cargo fmt

lint-rust:
  cargo clippy --fix --allow-dirty

test-rust:
  cargo check
