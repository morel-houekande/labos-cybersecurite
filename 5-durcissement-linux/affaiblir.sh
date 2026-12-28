#!/bin/bash
# Reproduit des erreurs de configuration courantes
cat > /etc/ssh/sshd_config <<'X'
PermitRootLogin yes
PasswordAuthentication yes
PermitEmptyPasswords yes
MaxAuthTries 20
X11Forwarding yes
UsePAM yes
Subsystem sftp /usr/lib/openssh/sftp-server
X
useradd -m stagiaire
useradd -o -u 0 -g 0 -M -s /bin/bash sauvegarde      # deuxième compte tout-puissant
mkdir -p /srv/partage && echo "salaires 2026" > /srv/partage/paie.txt
chmod 777 /srv/partage && chmod 666 /srv/partage/paie.txt
chmod 644 /etc/shadow                                # mots de passe lisibles par tous
