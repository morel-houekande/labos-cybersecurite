#!/bin/bash
# Départ d'un employé : on désactive son compte et on retire ses accès
# Usage : sudo bash depart_employe.sh amartin
CONF=/var/lib/labo-ad/etc/smb.conf
[ -z "$1" ] && { echo "Usage : $0 identifiant"; exit 1; }
samba-tool user disable "$1" -s $CONF || exit 1
samba-tool user getgroups "$1" -s $CONF | grep '^GRP_' | while read -r g; do
  samba-tool group removemembers "$g" "$1" -s $CONF
done
echo "Compte $1 désactivé, accès retirés."
