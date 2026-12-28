# Projet 1 : analyser un trafic réseau et détecter deux risques

Du trafic est capturé dans un environnement de test, puis analysé avec
tcpdump, TShark et un script Python. Le script repère un mot de passe envoyé
en clair et un scan de ports.

Tout le trafic est généré sur la machine de test.

## Étapes

**1. Installer les outils** (une seule fois)

    bash installer.sh

**2. Terminal A : lancer le site de test**

    python3 site_test.py

**3. Terminal B : lancer la capture**

    sudo tcpdump -i any -w capture.pcap 'port 8080 or port 53 or (host 127.0.0.1 and portrange 20-60)'

**4. Terminal C : générer du trafic**

    dig example.com
    curl http://127.0.0.1:8080
    curl -d "user=test&password=MotDePasseBidon" http://127.0.0.1:8080
    for p in $(seq 20 60); do timeout 1 bash -c "echo > /dev/tcp/127.0.0.1/$p" 2>/dev/null; done

Puis Ctrl+C dans le terminal B.

**5. Regarder la capture**

    tshark -r capture.pcap | head -30
    tshark -r capture.pcap -Y "http.request.method == POST" -V | grep password

**6. Lancer l'analyse**

    python3 analyse.py capture.pcap

## À retenir

- **La poignée de main TCP :** une connexion s'ouvre en trois temps. Le client
  envoie SYN (« je peux me connecter ? »), le serveur répond SYN-ACK (« oui »),
  le client confirme avec ACK. Les données ne passent qu'après.
- **HTTP contre HTTPS :** HTTP envoie tout en texte lisible, donc n'importe qui
  sur le trajet peut lire le mot de passe. HTTPS chiffre l'échange : on voit
  qu'il y a du trafic, mais pas son contenu.
- **Ce qui trahit un scan de ports :** une seule adresse envoie des demandes de
  connexion (SYN) vers beaucoup de ports différents de la même machine. Un
  visiteur normal n'en vise qu'un ou deux. Le script donne l'alerte à partir de
  15 ports.
- **Les limites du script :** il compte les ports sur toute la capture, sans
  tenir compte du temps. Un attaquant passe inaperçu s'il vise moins de 15 ports,
  s'il répartit le scan entre plusieurs adresses, ou s'il est assez lent pour
  s'étaler sur plusieurs captures.
