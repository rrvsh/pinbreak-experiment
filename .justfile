run:
  nix run

build:
  nix build

check: format lint test

nice: format lint

format: format-rust format-nix

lint: lint-rust lint-nix

test: test-rust test-nix

format-rust:
  cargo fmt

lint-rust:
  cargo clippy --fix --allow-dirty

test-rust:
  cargo check

format-nix:
  treefmt

lint-nix:
  statix check
  statix fix
  deadnix -e

test-nix:
  nix flake check
