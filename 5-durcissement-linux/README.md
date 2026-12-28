# Projet 5 : auditer et sécuriser un serveur Linux

Un serveur volontairement mal configuré est audité avec six contrôles et avec
Lynis, puis corrigé et audité de nouveau.

## Étapes

    docker build -t labo-durcissement .
    docker run -d --name labo-serveur labo-durcissement
    bash auditer.sh

Corriger, puis vérifier :

    docker exec labo-serveur bash durcir.sh
    bash auditer.sh

Tout supprimer : `docker rm -f labo-serveur`

## Les failles et leur correction

| Faille | Risque | Correction |
|---|---|---|
| Connexion SSH directe en root | L'attaquant connaît déjà le nom du compte le plus puissant | `PermitRootLogin no` |
| Mots de passe vides acceptés | Entrée sans mot de passe | `PermitEmptyPasswords no` |
| 20 essais par connexion | Facilite la force brute | `MaxAuthTries 3` |
| Deuxième compte avec l'UID 0 | Porte dérobée avec tous les droits | Compte supprimé |
| `/etc/shadow` lisible par tous | Les mots de passe chiffrés peuvent être volés puis cassés | Droits 640 |
| Fichier de paie ouvert à tous | Fuite de données personnelles | Droits 640, groupe comptabilité |

## À retenir

- **Moindre privilège :** chacun a seulement les droits dont il a besoin.
- **UID 0 :** c'est le numéro qui fait l'administrateur, pas le nom « root ».
- **Droits 640 :** le propriétaire lit et écrit, le groupe lit, les autres rien.
- **Toujours tester avant d'appliquer :** `sshd -t` vérifie la configuration, car
  une erreur dans SSH peut fermer la porte à l'administrateur lui-même.
