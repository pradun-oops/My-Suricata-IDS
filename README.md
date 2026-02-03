My-Suricata-IDS 🛡️

A portable, automated Network Intrusion Detection System (NIDS) lab for security researchers.

This project deploys a high-performance Suricata sensor integrated with the EveBox alert management interface. It is designed to bridge the gap between raw log analysis and real-time threat hunting.
📑 Table of Contents

    Architecture

    Key Features

    Threat Detection Capabilities

    Getting Started

    Usage

    MITRE ATT&CK Mapping

🏗️ Architecture

The system follows a "Sensor-to-Vault" architecture:

    Suricata Engine: Monitors live traffic on eth0 using custom-tuned signatures.

    JSON Output (EVE): Records unified event data for all network activity.

    EveBox Server: Consumes EVE logs into a local SQLite database for persistence.

    IDS Vault: A dedicated safe folder for archived logs and security artifacts.

✨ Key Features

    Unified Dashboard: Real-time event visualization via EveBox (Web GUI).

    Automated Deployment: Single-command setup for installation and execution.

    Portable Structure: Modular directory layout that works on any Debian-based system.

    Smart Vaulting: Automatic organization of logs into a persistent safe folder.

🛡️ Threat Detection Capabilities

The system includes 20+ custom rules mapped to real-world attack vectors:

    Web Exploits: Detection of Log4Shell, SQL Injection, and Shellshock attempts.

    Reconnaissance: Identification of Nmap SYN scans and OS Fingerprinting.

    Post-Exploitation: Detection of Metasploit (Meterpreter) C2 reverse shell traffic.

    Malware C2: Monitoring for unauthorized outbound connections on suspicious ports.

🚀 Getting Started
Prerequisites

    Kali Linux or Debian/Ubuntu-based distribution.

    Root or sudo privileges.

Quick Setup
Bash

# Clone the repository
git clone https://github.com/yourusername/My-Suricata-IDS.git
cd My-Suricata-IDS

# Install dependencies
chmod +x *.sh
./install.sh

🛠️ Usage
1. Launch the Stack

Start the sensor, database, and GUI in one command:
Bash

sudo ./manage_ids.sh

    Web GUI: http://localhost:5636

    Text Alerts: Scrolled in real-time in your terminal.

2. Monitoring Alerts

Visit the EveBox dashboard to filter, categorize, and archive alerts.
3. Graceful Shutdown

To stop all background processes (Suricata and EveBox):
Bash

./stop_ids.sh

## 📸 Project Evidence & Technical Analysis

### 🖥️ Security Dashboard Overview
The EveBox dashboard provides a high-level visualization of network health, protocol distribution (UDP/TCP/ICMP), and top alert signatures detected by the Suricata engine.
![Dashboard Overview](assets/traffic_stats_visual.png)

### 🕵️ Threat Detection in Action
The system successfully identified and categorized several high-priority security events during active monitoring:

* **Reconnaissance Detection:** Successfully captured and logged Nmap Stealth (SYN) scans.
    ![Nmap Alert Details](assets/nmap_scan_details.png)
* **Lateral Movement Tracking:** Identification of internal probes targeting specific ports (e.g., 8080) within the local network.
    ![Alerts List](assets/alerts_list_view.png)
* **Protocol Anomalies:** Monitoring for malformed HTTP headers and response-request mismatches.

### 🔍 Deep Packet Forensics (JSON Analysis)
For every alert, the system generates a full JSON forensic breakdown. This includes Flow IDs, timestamps, and packet metadata, essential for incident response and root cause analysis.
![JSON Forensics](assets/alert_json_forensics.png)

### 📊 Live Network Event Stream
Beyond alerts, the system maintains a continuous feed of all network events, including DNS requests, TLS SNIs, and flow starts/ends for complete visibility.
![Events Stream](assets/live_events_stream.png)
