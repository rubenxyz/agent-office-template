#!/usr/bin/env bash
# Start the agent in its own office.
#
# To customise:
#   - Another AGENTS.md tool: replace `claude` on the last line.
#   - Extra options: add them before "$@".
#   - A short command: add a shell alias that points to this file.
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

exec claude "$@"
