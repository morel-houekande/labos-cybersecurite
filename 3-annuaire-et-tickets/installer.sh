#!/bin/bash
# Installe le serveur d'annuaire (à lancer une seule fois)
sudo apt-get update -qq </dev/null
echo "krb5-config krb5-config/default_realm string ENTREPRISE.LAN" | sudo debconf-set-selections
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq samba samba-ad-dc krb5-user ldap-utils winbind iproute2 </dev/null
echo "Installation terminée."
