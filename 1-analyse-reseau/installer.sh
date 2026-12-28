#!/bin/bash
# Installe les outils du labo (à lancer une seule fois)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq tcpdump tshark curl dnsutils
pip install -q --break-system-packages scapy 2>/dev/null || pip install -q scapy
echo "Installation terminée."
