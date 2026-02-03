#!/bin/bash
echo "--- Stopping IDS Stack ---"
sudo killall suricata 2>/dev/null
killall evebox 2>/dev/null
echo "Done."
