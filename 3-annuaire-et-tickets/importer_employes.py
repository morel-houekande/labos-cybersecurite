"""Crée les services et les comptes des employés à partir d'un fichier CSV.
Usage : sudo python3 importer_employes.py employes.csv
"""
import csv
import os
import secrets
import string
import subprocess
import sys

CONF = "/var/lib/labo-ad/etc/smb.conf"
BASE = "DC=entreprise,DC=lan"
SORTIE = "mots_de_passe_provisoires.csv"


def samba(*args):
    """Lance une commande samba-tool et renvoie (réussite, message)."""
    r = subprocess.run(["samba-tool", *args, "-s", CONF], capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr).strip()


def mot_de_passe(longueur=14):
    """Mot de passe aléatoire avec majuscule, minuscule, chiffre et symbole."""
    alphabet = string.ascii_letters + string.digits + "!?%+-"
    while True:
        mdp = "".join(secrets.choice(alphabet) for _ in range(longueur))
        if (any(c.islower() for c in mdp) and any(c.isupper() for c in mdp)
                and any(c.isdigit() for c in mdp) and any(c in "!?%+-" for c in mdp)
                and mdp[0].isalpha()):
            return mdp


def main(fichier):
    with open(fichier, encoding="utf-8") as f:
        employes = list(csv.DictReader(f))

    # Une unité d'organisation et un groupe par service
    for service in sorted({e["service"] for e in employes}):
        ok, message = samba("ou", "create", f"OU={service},{BASE}")
        if ok:
            ok, message = samba("group", "add", f"GRP_{service}", f"--groupou=OU={service}")
        print(f"Service créé : {service}" if ok else f"Ignoré       : {service} ({message.splitlines()[-1]})")

    provisoires = []
    for e in employes:
        mdp = mot_de_passe()
        ok, message = samba(
            "user", "create", e["identifiant"], mdp,
            f"--given-name={e['prenom']}", f"--surname={e['nom']}",
            f"--userou=OU={e['service']}", "--must-change-at-next-login")
        if ok:
            samba("group", "addmembers", f"GRP_{e['service']}", e["identifiant"])
            provisoires.append((e["identifiant"], mdp))
            print(f"Compte créé  : {e['identifiant']} ({e['service']})")
        else:
            print(f"Ignoré       : {e['identifiant']} ({message.splitlines()[-1]})")

    # Mots de passe provisoires, lisibles seulement par l'administrateur
    if provisoires:
        droits = os.open(SORTIE, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
        with os.fdopen(droits, "w", encoding="utf-8", newline="") as f:
            csv.writer(f).writerows([("identifiant", "mot_de_passe"), *provisoires])
        print(f"Mots de passe provisoires dans {SORTIE}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
