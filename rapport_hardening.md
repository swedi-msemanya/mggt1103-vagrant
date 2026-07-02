# Rapport Hardening

## Capture Lynis
![Capture Lynis](images/lynis-initial.png)

## Actions entreprises
1. **Suggestion : Activer pam_pwquality**
   - Commande : `sudo apt install -y libpam-pwquality`
   - Modification : `/etc/pam.d/common-password` → ajout de `minlen=12 ucredit=-1 lcredit=-1 dcredit=-1 ocredit=-1 enforce_for_root`

2. **Suggestion : Restreindre sudo avec principe du moindre privilège**
   - Commande : `sudo visudo -f /etc/sudoers.d/net-admin`
   - Ajout : `vagrant ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart systemd-networkd`

3. **Suggestion : Configurer ACLs pour fichiers sensibles**
   - Commande : `sudo setfacl -m u:vagrant:r /tmp/secret.txt`
   - Vérification : `getfacl /tmp/secret.txt`

## Différence SIGTERM vs SIGKILL
- **SIGTERM (15)** : demande polie au processus de s’arrêter. Le programme peut libérer ses ressources avant de quitter.
- **SIGKILL (9)** : arrêt brutal immédiat. Le processus est tué sans possibilité de nettoyage.

## Limites dans limits.conf
Nous avons ajouté une limitation dans `/etc/security/limits.conf` pour restreindre les ressources par utilisateur.  
Cela permet d’éviter qu’un seul utilisateur consomme toute la mémoire ou CPU.  
En pratique, cela protège la stabilité du serveur en imposant des quotas raisonnables.
# Rapport Hardening

## Capture Lynis
![Capture Lynis](images/lynis-initial.png)

## Actions entreprises
1. **Suggestion : Activer pam_pwquality**
   - Commande : `sudo apt install -y libpam-pwquality`
   - Modification : `/etc/pam.d/common-password` → ajout de `minlen=12 ucredit=-1 lcredit=-1 dcredit=-1 ocredit=-1 enforce_for_root`

2. **Suggestion : Restreindre sudo avec principe du moindre privilège**
   - Commande : `sudo visudo -f /etc/sudoers.d/net-admin`
   - Ajout : `vagrant ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart systemd-networkd`
mu
3. **Suggestion : Configurer ACLs pour fichiers sensibles**
   - Commande : `sudo setfacl -m u:vagrant:r /tmp/secret.txt`
   - Vérification : `getfacl /tmp/secret.txt`

## Différence SIGTERM vs SIGKILL
- **SIGTERM (15)** : demande polie au processus de s’arrêter. Le programme peut libérer ses ressources avant de quitter.
- **SIGKILL (9)** : arrêt brutal immédiat. Le processus est tué sans possibilité de nettoyage.

## Limites dans limits.conf
Nous avons ajouté une limitation dans `/etc/security/limits.conf` pour restreindre les ressources par utilisateur.  
Cela permet d’éviter qu’un seul utilisateur consomme toute la mémoire ou CPU.  
En pratique, cela protège la stabilité du serveur en imposant des quotas raisonnables.

