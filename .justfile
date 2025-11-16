run:
  cargo run

check: format lint test

nice: format lint

format: format-rust

lint: lint-rust

test: test-rust

format-rust:
  cargo fmt

lint-rust:
  cargo clippy --fix

test-rust:
  cargo check
