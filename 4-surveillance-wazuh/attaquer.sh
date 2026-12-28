#!/bin/bash
# Simule une attaque : 12 mots de passe faux sur le serveur du labo
for mdp in 123456 password azerty admin root toor letmein qwerty soleil bonjour motdepasse 000000; do
  docker compose exec -T attaquant sshpass -p "$mdp" \
    ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=5 \
    -o NumberOfPasswordPrompts=1 employe@serveur true 2>/dev/null
  echo "Essai avec $mdp : refusé"
done
