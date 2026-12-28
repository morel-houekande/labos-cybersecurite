#!/bin/bash
# Lance mes contrôles, puis l'audit Lynis, sur le serveur du labo
docker exec labo-serveur bash verifier.sh
docker exec labo-serveur lynis audit system --quick --no-colors 2>/dev/null \
  | grep -E "Hardening index|Warnings \(|Suggestions \("
