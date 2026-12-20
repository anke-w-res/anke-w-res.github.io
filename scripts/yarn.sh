#!/bin/sh
# Run the project-pinned Yarn release without requiring Corepack or a global Yarn.
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
export ASTRO_TELEMETRY_DISABLED="${ASTRO_TELEMETRY_DISABLED:-1}"
exec node "$SCRIPT_DIR/../.yarn/releases/yarn-4.13.0.cjs" "$@"
