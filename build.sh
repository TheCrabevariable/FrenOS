#!/usr/bin/env bash
set -euo pipefail

# Top-level convenience wrapper for the archiso builder.
# All build logic lives in arf-linux-iso/build.sh.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILDER="$SCRIPT_DIR/arf-linux-iso/build.sh"

if [ ! -f "$BUILDER" ]; then
  printf '==> ISO builder not found: %s\n' "$BUILDER" >&2
  exit 1
fi

if [ ! -x "$BUILDER" ]; then
  printf '==> ISO builder is not executable: %s\n' "$BUILDER" >&2
  printf '    Fix with: chmod +x %s\n' "$BUILDER" >&2
  exit 1
fi

printf '==> Building FrenOS ISO via %s\n' "$BUILDER"
exec "$BUILDER" "$@"
