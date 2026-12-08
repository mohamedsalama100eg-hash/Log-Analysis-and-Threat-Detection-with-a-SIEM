# Splunk & Firewall Setup

## 1. Create the index

From the Splunk CLI:

sudo /opt/splunk/bin/splunk add index soc_lab -auth admin:<password>

Or from the web UI: `Settings > Indexes > New Index` → name: `soc_lab`.

## 2. Add log sources as monitors

sudo /opt/splunk/bin/splunk add monitor /var/log/auth.log -index soc_lab -sourcetype linux_secure
sudo /opt/splunk/bin/splunk add monitor /var/log/syslog -index soc_lab -sourcetype syslog
sudo /opt/splunk/bin/splunk add monitor /var/log/ufw.log -index soc_lab -sourcetype ufw

Or from the web UI: `Settings > Add Data > Monitor > Files & Directories`, selecting the
appropriate source type and index (`soc_lab`) for each file.

## 3. Verify ingestion

In Splunk Search & Reporting:

index=soc_lab | stats count by sourcetype

All three source types (`linux_secure`, `syslog`, `ufw`) should show non-zero event counts.

## 4. Configure the firewall (UFW) for port-scan logging

By default, UFW does not log every blocked attempt. Set a default-deny policy on incoming
traffic with full logging so blocked connections are recorded with source IP, destination
port, and protocol:

sudo ufw allow 22/tcp
sudo ufw default deny incoming
sudo ufw logging full
sudo ufw reload
sudo ufw status verbose

## 5. Enable SSH logging (target host)

sudo apt update
sudo apt install openssh-server -y
sudo systemctl enable --now ssh

Failed and successful SSH authentication attempts are then recorded in `/var/log/auth.log`.
