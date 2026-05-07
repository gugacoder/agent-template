#!/usr/bin/env bash
# Installs the shared Node dependencies used by every system under .systems/.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.systems"

npm install "$@"
