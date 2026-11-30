#!/usr/bin/env bash
# Thin wrapper: drift-gate against DynamicDevices/mender-mcu DD_PIN.
# Logic SoT: mender-mcu scripts/check-consumer-pin.sh
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WEST=${1:-"$ROOT/mender-mcu-integration/west.yml"}
[[ "$WEST" != /* ]] && WEST="$ROOT/$WEST"
# Freeze checker implementation; canonical DD_PIN still follows maintained main.
export MENDER_MCU_PIN_BRANCH=${MENDER_MCU_PIN_BRANCH:-main}
URL=${MENDER_MCU_CHECK_SCRIPT_URL:-https://raw.githubusercontent.com/DynamicDevices/mender-mcu/67b124a27b7e77f9d04eb0c2df54dc2f87d8616a/scripts/check-consumer-pin.sh}
curl -fsSL "$URL" | bash -s -- "$WEST"
