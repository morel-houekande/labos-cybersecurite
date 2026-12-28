#!/bin/bash
# Politique de mots de passe : longueur, complexité, blocage après 5 erreurs
samba-tool domain passwordsettings set -s /var/lib/labo-ad/etc/smb.conf \
  --min-pwd-length=12 --complexity=on --history-length=10 \
  --account-lockout-threshold=5 --account-lockout-duration=15 --reset-account-lockout-after=15
