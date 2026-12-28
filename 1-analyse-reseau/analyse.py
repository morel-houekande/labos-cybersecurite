"""Analyse une capture réseau (.pcap).
Usage : python3 analyse.py capture.pcap
"""
import logging
import sys
from collections import Counter, defaultdict

logging.getLogger("scapy.runtime").setLevel(logging.ERROR)
from scapy.all import DNSQR, IP, TCP, UDP, Raw, rdpcap

SEUIL_SCAN = 15  # nombre de ports différents visés avant de donner l'alerte


def protocoles(paquets):
    """Compte les paquets TCP, UDP et autres."""
    compte = Counter()
    for p in paquets:
        compte["TCP" if TCP in p else "UDP" if UDP in p else "Autre"] += 1
    return compte


def noms_dns(paquets):
    """Liste les noms de domaine demandés."""
    return sorted({p[DNSQR].qname.decode().rstrip(".") for p in paquets if DNSQR in p})


def identifiants_en_clair(paquets):
    """Cherche des mots de passe envoyés sans chiffrement."""
    trouves = []
    for p in paquets:
        if IP in p and TCP in p and Raw in p:
            texte = p[Raw].load.decode(errors="ignore")
            if "password=" in texte:
                ligne = next(l for l in texte.splitlines() if "password=" in l)
                trouves.append((p[IP].src, p[IP].dst, p[TCP].dport, ligne))
    return trouves


def scans_de_ports(paquets):
    """Repère une adresse qui frappe à beaucoup de ports différents.

    Une demande de connexion TCP porte le drapeau SYN seul ("S").
    """
    ports_vises = defaultdict(set)
    for p in paquets:
        if IP in p and TCP in p and p[TCP].flags == "S":
            ports_vises[(p[IP].src, p[IP].dst)].add(p[TCP].dport)
    return {k: len(v) for k, v in ports_vises.items() if len(v) >= SEUIL_SCAN}


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    paquets = rdpcap(sys.argv[1])
    print(f"{len(paquets)} paquets analysés\n")
    print("Protocoles :", dict(protocoles(paquets)))
    print("Domaines demandés :", ", ".join(noms_dns(paquets)) or "aucun")
    for src, dst, port, ligne in identifiants_en_clair(paquets):
        print(f"[ALERTE] Mot de passe en clair {src} -> {dst}:{port} : {ligne}")
    for (src, dst), n in scans_de_ports(paquets).items():
        print(f"[ALERTE] Scan de ports probable : {src} a visé {n} ports de {dst}")
