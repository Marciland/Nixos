#!/usr/bin/env bash

set -euo pipefail

TARGET="1.98.1"

echo "Setting Rust toolchain to: $TARGET"
rustup default "$TARGET"

rustc_path="$(rustup which --toolchain "$TARGET" rustc)"
loader_path="${rustc_path%/bin/rustc}/lib/rustlib/nix-support/ld.so"
if [[ ! -L "$loader_path" || "$(patchelf --print-interpreter "$rustc_path")" != "$loader_path" ]]; then
  echo "Rust toolchain $TARGET uses a legacy Nix loader. Reinstall it with the current Nix rustup before continuing." >&2
  exit 1
fi

echo "Adding Rust components for: $TARGET"
rustup component add llvm-tools-preview --toolchain "$TARGET"
rustup component add rust-analyzer --toolchain "$TARGET"
rustup target add wasm32-unknown-unknown

CURRENT="$(rustup show active-toolchain | cut -d' ' -f1)"

rustup toolchain list | cut -d' ' -f1 | while read -r toolchain; do
  if [[ "$toolchain" != "$CURRENT" ]]; then
    echo "Uninstalling Rust toolchain: $toolchain"
    rustup toolchain uninstall "$toolchain"
  fi
done