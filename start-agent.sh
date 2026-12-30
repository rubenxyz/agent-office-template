#!/usr/bin/env bash
# Start the agent in its own office.
#
# To customise:
#   - Another AGENTS.md tool: replace `claude` on the last line.
#   - Extra options: add them before "$@".
#   - The short command: a shell alias that points to this file. It is part of
#     the setup, not an extra: see step 6 in START-HERE.md.
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

exec claude "$@"
