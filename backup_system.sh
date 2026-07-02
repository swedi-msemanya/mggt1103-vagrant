#!/bin/bash
# backup_system.sh - Sauvegarde configs critiques

BACKUP_DIR="$HOME/system-backup-$(date +%F-%H%M)"
mkdir -p "$BACKUP_DIR"

# Sauvegarde sudoers
sudo cp /etc/sudoers.d/net-admin "$BACKUP_DIR/sudoers-net-admin"

# Sauvegarde PAM
sudo cp /etc/pam.d/common-password "$BACKUP_DIR/pam-common-password"

# Sauvegarde limits.conf
sudo cp /etc/security/limits.conf "$BACKUP_DIR/limits.conf"

# Sauvegarde ACLs sur secret.txt
getfacl /tmp/secret.txt > "$BACKUP_DIR/secret-acl.txt"

echo "Sauvegarde terminée dans $BACKUP_DIR"

