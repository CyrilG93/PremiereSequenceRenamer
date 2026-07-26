#!/bin/bash

# Refuse a release ZIP whose macOS installer contains Windows CRLF line endings.
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <release-zip>"
    exit 64
fi

RELEASE_ZIP="$1"
INSTALLER_PATH="PremiereSequenceRenamer/install_mac.sh"

if [ ! -f "$RELEASE_ZIP" ]; then
    echo "Release ZIP not found: $RELEASE_ZIP"
    exit 66
fi

# Read the archived installer itself so the check covers the exact distributed file.
if ! unzip -p "$RELEASE_ZIP" "$INSTALLER_PATH" | LC_ALL=C grep -q $'\r'; then
    echo "macOS installer validation passed: LF line endings confirmed."
    exit 0
fi

echo "macOS installer validation failed: install_mac.sh contains CRLF line endings."
exit 1
