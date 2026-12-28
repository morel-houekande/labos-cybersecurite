# Projet 2 : protéger un serveur avec un pare-feu Linux

Un petit réseau de trois machines est monté dans un environnement de test, puis
protégé par un pare-feu nftables. Seul le site web reste accessible, tout le
reste est bloqué.

    attaquant (10.0.1.2) --- pare-feu --- serveur (10.0.2.2)

Les trois machines sont des espaces réseau Linux isolés, sur une seule machine
de test. Aucun système extérieur n'est visé.

## Étapes

**1. Installer les outils** (une seule fois)

    bash installer.sh

**2. Créer le réseau**

    sudo bash creer_labo.sh

**3. Attaquer sans protection**

    sudo bash tester.sh

Les ports 80 (site), 22 (administration) et 3306 (base de données) répondent.

**4. Activer le pare-feu**

    sudo ip netns exec parefeu nft -f regles.nft

**5. Attaquer à nouveau**

    sudo bash tester.sh

Seul le port 80 répond.

**6. Vérifier ce qui a été bloqué**

    sudo ip netns exec parefeu nft list ruleset

**7. Tout supprimer**

    sudo bash nettoyer.sh

## Les règles, expliquées

- **`policy drop`** : tout est interdit par défaut, on n'ouvre que le nécessaire.
- **`tcp dport 80 accept`** : le site web est la seule chose publique.
- **`ct state established,related accept`** : les réponses aux connexions déjà
  acceptées peuvent repasser. Sans cette règle, le site ne répondrait plus.
- **`counter drop`** : chaque paquet bloqué est compté, ce qui garde une trace
  des tentatives.
- **`chain entree`** : le pare-feu se protège aussi lui-même.
