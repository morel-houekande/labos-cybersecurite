#!/bin/bash
# Crée un domaine compatible Active Directory dans une machine isolée "annuaire"
set -e
DOSSIER=/var/lib/labo-ad
MDP_ADMIN="${MDP_ADMIN:-LaboAdmin2027!}"   # mot de passe du labo, jamais un vrai

ip netns add annuaire
ip -n annuaire link set lo up
mkdir -p /etc/netns/annuaire
printf "search entreprise.lan\nnameserver 127.0.0.1\n" > /etc/netns/annuaire/resolv.conf

rm -rf $DOSSIER
samba-tool domain provision --realm=ENTREPRISE.LAN --domain=ENTREPRISE \
  --server-role=dc --dns-backend=SAMBA_INTERNAL --host-name=dc1 --host-ip=127.0.0.1 \
  --adminpass="$MDP_ADMIN" --targetdir=$DOSSIER >/tmp/provision.log 2>&1

ip netns exec annuaire samba -D -s $DOSSIER/etc/smb.conf
sleep 6
echo "Domaine entreprise.lan prêt."
