#!/bin/bash
echo "--- Installing Suricata and Dependencies ---"
sudo apt update
sudo apt install -y suricata jq unzip wget curl

echo "--- Installing EveBox ---"
wget https://evebox.org/files/release/latest/evebox-0.23.0-linux-x64.zip
unzip evebox-0.23.0-linux-x64.zip
mv evebox-0.23.0-linux-x64/evebox .
rm -rf evebox-0.23.0-linux-x64*

echo "--- Setup Complete ---"
