#!/bin/bash
# Simulates a TCP connect port scan against the target host.
# Run from an attacker host (e.g. Kali Linux) on the same network as the target.
#
# Usage: ./nmap_port_scan.sh <target-ip>

TARGET_IP="${1:-192.168.1.100}"

echo "[*] Running Nmap TCP connect scan against ${TARGET_IP} (ports 1-1000)"
nmap -sT -p 1-1000 "$TARGET_IP"
