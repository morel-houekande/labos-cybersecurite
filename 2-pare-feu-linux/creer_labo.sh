#!/bin/bash
# Crée trois machines virtuelles légères reliées entre elles :
#   attaquant (10.0.1.2) --- pare-feu (10.0.1.1 | 10.0.2.1) --- serveur (10.0.2.2)
set -e
for m in attaquant parefeu serveur; do
  ip netns add $m
  ip -n $m link set lo up
done

# Câble entre l'attaquant et le pare-feu
ip link add a0 type veth peer name f1
ip link set a0 netns attaquant && ip link set f1 netns parefeu
ip -n attaquant addr add 10.0.1.2/24 dev a0 && ip -n attaquant link set a0 up
ip -n parefeu addr add 10.0.1.1/24 dev f1 && ip -n parefeu link set f1 up

# Câble entre le pare-feu et le serveur
ip link add s0 type veth peer name f2
ip link set s0 netns serveur && ip link set f2 netns parefeu
ip -n serveur addr add 10.0.2.2/24 dev s0 && ip -n serveur link set s0 up
ip -n parefeu addr add 10.0.2.1/24 dev f2 && ip -n parefeu link set f2 up

# Chaque machine passe par le pare-feu, qui transmet le trafic
ip -n attaquant route add default via 10.0.1.1
ip -n serveur route add default via 10.0.2.1
ip netns exec parefeu sysctl -qw net.ipv4.ip_forward=1

# Services du serveur : site web (80), administration (22), base de données (3306)
mkdir -p /tmp/site && echo "Site web de l'entreprise" > /tmp/site/index.html
for port in 80 22 3306; do
  ip netns exec serveur python3 -m http.server $port --directory /tmp/site >/dev/null 2>&1 &
done
sleep 1
echo "Labo prêt : attaquant -> pare-feu -> serveur"
