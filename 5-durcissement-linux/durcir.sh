#!/bin/bash
# Corrige chaque faille trouvée par l'audit
set -e

# 1. SSH : pas de root, pas de mot de passe vide, trois essais, pas d'affichage distant
cat > /etc/ssh/sshd_config <<'X'
PermitRootLogin no
PasswordAuthentication yes
PermitEmptyPasswords no
MaxAuthTries 3
MaxSessions 2
LoginGraceTime 30
ClientAliveInterval 300
ClientAliveCountMax 2
X11Forwarding no
AllowTcpForwarding no
AllowAgentForwarding no
TCPKeepAlive no
Compression no
LogLevel VERBOSE
Banner /etc/issue.net
UsePAM yes
Subsystem sftp /usr/lib/openssh/sftp-server
X
sshd -t                                   # vérifie la configuration avant de l'appliquer
echo "Accès réservé aux personnes autorisées. Activité enregistrée." | tee /etc/issue /etc/issue.net >/dev/null

# 2. Comptes : on supprime le faux compte administrateur
sed -i '/^sauvegarde:/d' /etc/passwd /etc/shadow

# 3. Fichiers sensibles
chown root:shadow /etc/shadow && chmod 640 /etc/shadow
groupadd -f comptabilite
chown -R root:comptabilite /srv/partage
chmod 750 /srv/partage && chmod 640 /srv/partage/paie.txt

# 4. Mots de passe : durée de vie et robustesse
sed -i -E 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS 365/; s/^PASS_MIN_DAYS.*/PASS_MIN_DAYS 1/; s/^UMASK.*/UMASK 027/' /etc/login.defs
printf "minlen = 12\nminclass = 3\n" > /etc/security/pwquality.conf

echo "Durcissement terminé."
