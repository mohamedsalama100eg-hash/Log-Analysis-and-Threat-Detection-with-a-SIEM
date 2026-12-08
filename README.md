## Real-Time Log Analysis and Threat Detection with a SIEM

A SOC lab project: ingest logs into Splunk (used as an alternative to IBM QRadar), write custom
detection rules, simulate real attack techniques, and investigate the resulting alerts —
mapped to the MITRE ATT&CK framework.

## Environment

| Component            | Detail                                                        |
|-----------------------|----------------------------------------------------------------|
| SIEM Platform         | Splunk Enterprise 10.6.2.5                                      |
| Target / Log Source   | Ubuntu Server (VMware) — `auth.log`, `syslog`, `ufw.log`        |
| Attack Simulation     | Kali Linux (VirtualBox) — Hydra, Nmap                           |
| Host Firewall         | UFW, default-deny incoming, full logging                       |
| Detection Mapping     | MITRE ATT&CK                                                    |

## Repository Structure

```
.
├── README.md
├── setup/
│   └── splunk_and_firewall_setup.md      # Index creation, log source config, UFW config
├── splunk-queries/
│   ├── 01_brute_force_T1110.spl
│   ├── 02_port_scan_T1046.spl
│   └── 03_unauthorized_access_T1078.spl
├── attack-simulation/
│   ├── hydra_brute_force.sh
│   └── nmap_port_scan.sh
├── docs/
│   └── Project4_QRadar_SIEM_Report.docx  # Full written report
└── screenshots/
    ├── 01_index_and_sources/
    ├── 02_brute_force_alert/
    ├── 03_port_scan_alert/
    └── 04_unauthorized_access_alert/
```

## Detection Rules Summary

| Rule                                  | MITRE ATT&CK | Trigger Condition                                                      |
|----------------------------------------|--------------|---------------------------------------------------------------------------|
| Brute Force SSH Detection              | T1110        | > 5 failed SSH logins, same source IP, within 5 minutes                  |
| Port Scan Detection                    | T1046        | > 15 distinct destination ports blocked, same source IP, within 5 minutes |
| Unauthorized Access After Failed Logins| T1078        | At least one failed login AND one subsequent success, same source IP     |

Each rule is a scheduled Splunk search (SPL), saved as a High-severity Alert, running every minute
against the last 5 minutes of data, and surfaced in Splunk's **Triggered Alerts** view.

## How to Reproduce

1. Set up Splunk and the log sources — see [`setup/splunk_and_firewall_setup.md`](setup/splunk_and_firewall_setup.md).
2. Load each query in [`splunk-queries/`](splunk-queries/) into Splunk Search & Reporting and save it as a Scheduled Alert.
3. Run the attack simulations from an attacker host (Kali Linux) against the target —
   scripts in [`attack-simulation/`](attack-simulation/).
4. Confirm each alert fires in **Activity > Triggered Alerts**.

## Full Report

See [`docs/Project4_QRadar_SIEM_Report.docx`](docs/Project4_QRadar_SIEM_Report.docx) for the
complete write-up: setup documentation, per-incident analysis, corrective actions, and
preventive measures.

## Author

Mohamed Emad Salama    
