#!/bin/bash
# Contrôle six points de sécurité et donne un score
ok=0; total=0
controle() {  # controle "nom" commande...
  total=$((total+1)); local nom="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "[OK]     $nom"; ok=$((ok+1)); else echo "[DANGER] $nom"; fi
}
ssh_vaut() { sshd -T 2>/dev/null | grep -qix "$1"; }
un_seul_root() { [ "$(awk -F: '$3==0' /etc/passwd | wc -l)" = 1 ]; }
prive() { [ $(( 0$(stat -c %a "$1") & 0$2 )) = 0 ]; }

controle "Connexion SSH directe en root interdite"  ssh_vaut "permitrootlogin no"
controle "Mots de passe vides refusés"              ssh_vaut "permitemptypasswords no"
controle "Trois essais maximum par connexion"       ssh_vaut "maxauthtries 3"
controle "Un seul compte administrateur"            un_seul_root
controle "Fichier des mots de passe protégé"        prive /etc/shadow 037
controle "Fichier de paie protégé"                  prive /srv/partage/paie.txt 007
echo "Score : $ok/$total"
