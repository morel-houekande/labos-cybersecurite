#!/bin/bash
# Démarre les journaux, SSH et l'agent Wazuh
touch /var/log/auth.log && chown syslog:adm /var/log/auth.log
rsyslogd
/usr/sbin/sshd
grep -q "/var/log/auth.log" /var/ossec/etc/ossec.conf || cat >> /var/ossec/etc/ossec.conf <<'X'
<ossec_config>
  <localfile>
    <log_format>syslog</log_format>
    <location>/var/log/auth.log</location>
  </localfile>
</ossec_config>
X
until /var/ossec/bin/wazuh-control start && sleep 5 && grep -q "Connected to the server" /var/ossec/logs/ossec.log; do
  sleep 10; /var/ossec/bin/wazuh-control stop >/dev/null
done
tail -F /var/ossec/logs/ossec.log
