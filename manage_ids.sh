#!/bin/bash

# --- Portable Paths ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
CONFIG="$SCRIPT_DIR/config/suricata.yaml"
RULES="$SCRIPT_DIR/rules/local.rules"
VAULT_DIR="$SCRIPT_DIR/IDS_Vault"
LOG_DIR="/var/log/suricata"
EVE_LOG="$LOG_DIR/eve.json"
OUTPUT_FILE="$HOME/ids_alerts_log.txt"
GUI_URL="http://localhost:5636"

echo "--- [1/3] Validating Suricata Configuration ---"
sudo suricata -T -c "$CONFIG" -S "$RULES" -v
if [ $? -ne 0 ]; then 
    echo "❌ Error: Suricata configuration test failed."
    exit 1 
fi

echo "--- [2/3] Starting Suricata & EveBox GUI ---"
sudo suricata -D -c "$CONFIG" -S "$RULES" -i eth0 -k none 2>/dev/null
mkdir -p "$VAULT_DIR"

# Start EveBox
./evebox server -D "$VAULT_DIR" --datastore sqlite --input "$EVE_LOG" > "$VAULT_DIR/gui.log" 2>&1 &
GUI_PID=$!

echo "----------------------------------------------------"
echo "✅ IDS and GUI Started!"
echo "🔗 Access Link: $GUI_URL"
echo "----------------------------------------------------"

# Extract Credentials
sleep 2
CREDENTIALS=$(grep -i "Created administrator" "$VAULT_DIR/gui.log")
if [ -z "$CREDENTIALS" ]; then
    echo "🔑 Admin account already exists. Use your previous password."
else
    PASS_CLEAN=$(echo "$CREDENTIALS" | awk -F'password=' '{print $2}')
    echo "🔑 FIRST RUN DETECTED!"
    echo "Username: admin"
    echo "Password: $PASS_CLEAN"
fi
echo "----------------------------------------------------"

# --- NEW: Auto-open Browser ---
echo "🌍 Opening EveBox in your browser..."
( xdg-open "$GUI_URL" || firefox "$GUI_URL" || google-chrome "$GUI_URL" ) &>/dev/null &

# --- [3/3] Real-time Monitoring ---
echo "Opening real-time alert log: $OUTPUT_FILE"
sudo tail -f $LOG_DIR/fast.log | tee -a "$OUTPUT_FILE"
