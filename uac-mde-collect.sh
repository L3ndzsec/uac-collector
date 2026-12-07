#!/bin/bash
# uac-mde-collect.sh - MDE Live Response collection wrapper
# Extracts UAC and runs the ir_triage profile.
# Output archive is written to /tmp for retrieval via getfile.
set -e

WORK_DIR="/var/opt/microsoft/mdatp/response"
OUTPUT_NAME=uac-$(hostname -s)-linux-$(date +%Y%m%d%H%M)

echo "[*] UAC collection $OUTPUT_NAME"
echo "[*] Extracting UAC..."
tar -zxf "$WORK_DIR/uac-3.4.0.tar.gz" -C "$WORK_DIR"

echo "[*] Running UAC ir_triage profile..."
cd "$WORK_DIR/uac-3.4.0"
./uac -p ir_triage \
    --output-base-name "$OUTPUT_NAME" \
    /tmp

ARCHIVE="/tmp/$OUTPUT_NAME.tar.gz"
LOG="/tmp/$OUTPUT_NAME.log"
echo "[DONE] $ARCHIVE"
ls -lh "$ARCHIVE"
echo ""
echo "To retrieve artifacts, run the following in Live Response:"
echo "  getfile $ARCHIVE"
echo "  getfile $LOG"
