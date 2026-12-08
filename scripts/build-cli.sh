#!/usr/bin/env bash
# Build KacongCode CLI binaries from source.
#
# Usage:
#   ./scripts/build-cli.sh linux-x64
#   ./scripts/build-cli.sh windows-x64
#   ./scripts/build-cli.sh linux-x64 windows-x64
#
# Each target builds into its own directory so building Windows does not wipe
# the Linux artifact (the upstream script clears packages/cli/dist by default).
#
# Outputs:
#   packages/cli/dist-<target>/cli-<target>/bin/opencode[.exe]
#   releases/kacongcode-<target>[.exe]
set -euo pipefail

cd "$(dirname "$0")/.."
VERSION="$(tr -d '[:space:]' < VERSION)"
CHANNEL="${OPENCODE_CHANNEL:-latest}"
export OPENCODE_CHANNEL="$CHANNEL"
export OPENCODE_VERSION="${OPENCODE_VERSION:-$VERSION}"

if [ "$#" -eq 0 ]; then
  set -- linux-x64
fi

mkdir -p releases
archive=".cache/bun-app-archive.bin"
archive_path="packages/cli/${archive}"

for target in "$@"; do
  case "$target" in
    linux-x64|linux-arm64|linux-x64-musl|windows-x64|windows-arm64)
      ;;
    *)
      echo "unknown target: $target" >&2
      exit 1
      ;;
  esac

  outdir="dist-${target}"
  if [ -f "$archive_path" ]; then
    # Reuse the web UI archive produced by the first target instead of
    # rebuilding the whole app for every platform.
    export OPENCODE_APP_ARCHIVE="$archive"
  else
    unset OPENCODE_APP_ARCHIVE
  fi

  echo "==> building CLI for $target"
  OPENCODE_TARGET="$target" bun run --cwd packages/cli build -- --outdir="$outdir"

  src="packages/cli/${outdir}/cli-${target}/bin/opencode"
  if [ ! -f "$src" ]; then
    src="$(find "packages/cli/${outdir}" -path "*/cli-${target}/bin/opencode*" -type f -print -quit)"
  fi
  if [ -z "${src:-}" ] || [ ! -f "$src" ]; then
    echo "build produced no binary for $target" >&2
    exit 1
  fi

  case "$target" in
    windows-*)
      cp "$src" "releases/kacongcode-${target}.exe"
      echo "    -> releases/kacongcode-${target}.exe"
      ;;
    *)
      cp "$src" "releases/kacongcode-${target}"
      chmod 755 "releases/kacongcode-${target}"
      echo "    -> releases/kacongcode-${target}"
      ;;
  esac
done
