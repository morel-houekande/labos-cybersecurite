"""Résume les alertes de sécurité de Wazuh.
Usage : python3 voir_alertes.py [niveau_minimum]
"""
import json
import subprocess
import sys
from collections import Counter

niveau_min = int(sys.argv[1]) if len(sys.argv) > 1 else 5
brut = subprocess.run(
    ["docker", "compose", "exec", "-T", "manager", "cat", "/var/ossec/logs/alerts/alerts.json"],
    capture_output=True, text=True, check=True).stdout

compte = Counter()
for ligne in brut.splitlines():
    try:
        a = json.loads(ligne)
    except json.JSONDecodeError:
        continue
    r = a["rule"]
    if a["agent"]["name"] == "serveur" and r["level"] >= niveau_min and a.get("data", {}).get("srcip"):
        compte[(r["level"], r["id"], r["description"], a["data"]["srcip"])] += 1

if not compte:
    print("Aucune alerte pour l'instant.")
for (niveau, regle, texte, ip), n in sorted(compte.items(), reverse=True):
    print(f"Niveau {niveau:>2} | règle {regle} | {n:>2} fois | {ip} | {texte}")
