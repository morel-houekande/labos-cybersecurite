# Projet 4 : détecter une attaque avec Wazuh

Wazuh surveille un serveur. Une machine attaquante essaie des mots de passe au
hasard en SSH, et une règle écrite pour ce labo transforme cette série d'échecs
en alerte critique.

    attaquant ---> serveur (SSH + agent Wazuh) ---> manager (règles et alertes)

Les trois machines sont des conteneurs isolés sur la machine de test.

## Étapes

    docker compose up -d --build
    docker compose exec manager /var/ossec/bin/agent_control -l

Attendre que l'agent `serveur` soit « Active », puis :

    bash attaquer.sh
    python3 voir_alertes.py

Tout arrêter : `docker compose down -v`

## À retenir

- **SIEM :** un outil qui rassemble les journaux de toutes les machines, les
  compare à des règles et prévient en cas de problème.
- **Agent et manager :** l'agent lit les journaux sur le serveur et les envoie.
  Le manager décide si c'est grave.
- **Pourquoi une règle à part :** un mot de passe faux, c'est banal. Six échecs
  en une minute depuis la même adresse, c'est une attaque.
- **T1110 :** le code « force brute » dans MITRE ATT&CK, le catalogue des
  techniques d'attaque que les équipes de sécurité utilisent.
- **Et après l'alerte :** vérifier si une connexion a réussi, bloquer l'adresse,
  puis changer les mots de passe concernés.
