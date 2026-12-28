# Labos de cybersécurité et d'administration réseau

Cinq labos autour des missions d'un technicien systèmes et réseaux : observer,
filtrer, gérer les comptes, surveiller, sécuriser.

| Projet | Outils | Résultat |
|---|---|---|
| [1. Analyse réseau](1-analyse-reseau) | tcpdump, TShark, Python | Repère un mot de passe en clair et un scan de ports |
| [2. Pare-feu](2-pare-feu-linux) | nftables | Bloque tout sauf le site web |
| [3. Annuaire et tickets](3-annuaire-et-tickets) | Samba (Active Directory), GLPI, Python | Crée les comptes depuis une liste, gère les départs |
| [4. Surveillance](4-surveillance-wazuh) | Wazuh, Docker | Transforme une attaque SSH en alerte critique |
| [5. Durcissement Linux](5-durcissement-linux) | Lynis, SSH, Bash | Passe de 0 à 6 contrôles réussis sur 6 |

Chaque dossier contient les étapes pour refaire le labo et les points à retenir.
Tout tourne dans un environnement de test isolé, avec des données fictives.

Labos construits avec l'aide d'une IA (Claude).
