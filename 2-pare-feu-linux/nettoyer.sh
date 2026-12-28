#!/bin/bash
# Supprime tout le labo pour repartir de zéro
pkill -f "http.server .* --directory /tmp/site"
for m in attaquant parefeu serveur; do ip netns del $m 2>/dev/null; done
echo "Labo supprimé."
