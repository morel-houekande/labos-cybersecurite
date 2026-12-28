#!/bin/bash
# Depuis l'attaquant, essaie chaque service du serveur
for port in 80 22 3306; do
  if ip netns exec attaquant nc -z -w 2 10.0.2.2 $port 2>/dev/null; then
    echo "Port $port : OUVERT"
  else
    echo "Port $port : bloqué"
  fi
done
