#!/bin/bash
# Installe les outils du labo (à lancer une seule fois)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq nftables iproute2 iputils-ping netcat-openbsd curl
echo "Installation terminée."
