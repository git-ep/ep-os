#!/usr/bin/env bash
set -euo pipefail

case "$(uname -m)" in
  x86_64)  arch="x86_64" ;;
  aarch64) arch="aarch64" ;;
  *) echo "Unsupported architecture: $(uname -m)" >&2; exit 1 ;;
esac

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-${arch}.zip" \
  -o "$tmpdir/awscliv2.zip"
unzip -q "$tmpdir/awscliv2.zip" -d "$tmpdir"
"$tmpdir/aws/install"

