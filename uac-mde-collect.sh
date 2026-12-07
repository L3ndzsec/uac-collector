#!/bin/bash
# uac-mde-collect.sh - MDE Live Response collection wrapper
# Extracts UAC and runs the ir_triage profile.
# Output archive is written to /tmp/ for retrieval via getfile.
set -e

WORK_DIR="$(dirname "$(readlink -f "$0")")"
OUTPUT_NAME="uac-$(hostname -s)-linux-$(date +%Y%m%d%H%M)"

echo "[*] UAC collection: $OUTPUT_NAME"
echo "[*] Extracting UAC..."
tar -zxf "$WORK_DIR/uac-3.4.0.tar.gz" -C "$WORK_DIR"

echo "[*] Running UAC ir_triage profile..."
"$WORK_DIR/uac-3.4.0/uac" -p ir_triage \
    --output-base-name "$OUTPUT_NAME" \
    /tmp/

ARCHIVE="/tmp/$OUTPUT_NAME.tar.gz"
echo "[DONE] $ARCHIVE"
ls -lh "$ARCHIVE"
