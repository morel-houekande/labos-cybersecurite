#!/bin/bash
# Supprime tout le labo
pkill -f "labo-ad/etc/smb.conf"; sleep 1
ip netns del annuaire 2>/dev/null
rm -rf /var/lib/labo-ad /etc/netns/annuaire
echo "Labo supprimé."
