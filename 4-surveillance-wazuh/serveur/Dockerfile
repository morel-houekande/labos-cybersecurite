FROM ubuntu:24.04
RUN apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
      openssh-server rsyslog curl gnupg procps ca-certificates \
 && curl -fsSL https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg \
 && echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list \
 && apt-get update -qq && WAZUH_MANAGER=manager DEBIAN_FRONTEND=noninteractive apt-get install -y -qq wazuh-agent=4.14.1-1 \
 && useradd -m employe && mkdir -p /run/sshd
COPY demarrer.sh /demarrer.sh
CMD ["bash", "/demarrer.sh"]
