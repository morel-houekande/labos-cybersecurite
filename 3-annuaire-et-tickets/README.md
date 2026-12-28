# Projet 3 : gérer les comptes et les tickets d'une entreprise

Un annuaire compatible Active Directory (Samba) est rempli automatiquement à
partir d'une liste d'employés, avec une politique de mots de passe et une
procédure de départ. GLPI sert à suivre les demandes des utilisateurs.

L'entreprise, les employés et les mots de passe sont fictifs.

## Étapes : l'annuaire

    bash installer.sh
    sudo bash creer_domaine.sh
    sudo bash securiser.sh
    sudo python3 importer_employes.py employes.csv

Voir les membres d'un service, puis simuler le départ d'Alice Martin :

    sudo samba-tool group listmembers GRP_Comptabilite -s /var/lib/labo-ad/etc/smb.conf
    sudo bash depart_employe.sh amartin
    sudo samba-tool group listmembers GRP_Comptabilite -s /var/lib/labo-ad/etc/smb.conf

Tout supprimer : `sudo bash nettoyer.sh`

## Étapes : les tickets

    docker compose up -d
    docker compose logs -f glpi

Quand l'installation est finie, GLPI répond sur le port 8090. Identifiants de
départ : `glpi` / `glpi`, à changer dès la première connexion.

Arrêter et tout effacer : `docker compose down -v`

## À retenir

- **Annuaire :** un seul endroit pour gérer les comptes. Un employé a un compte,
  pas un par logiciel.
- **Unité d'organisation (OU) et groupe :** l'OU range les comptes par service,
  le groupe donne les droits. On donne un droit au groupe, jamais à la personne.
- **Politique de mots de passe :** 12 caractères minimum et blocage 15 minutes
  après 5 erreurs, ce qui rend une attaque par essais très lente.
- **Départ d'un employé :** on désactive le compte au lieu de le supprimer, pour
  garder l'historique, et on retire les accès tout de suite.
- **Ticket :** chaque demande est écrite, attribuée et datée. On sait qui fait
  quoi, et on repère les pannes qui reviennent.
