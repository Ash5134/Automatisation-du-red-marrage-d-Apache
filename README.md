# 🖥️ TP Linux : Supervision et Redémarrage Automatique d'Apache

![Linux](https://img.shields.io/badge/Linux-Debian-red)
![Bash](https://img.shields.io/badge/Bash-Scripting-blue)
![Apache](https://img.shields.io/badge/Apache-WebServer-red)
![Cron](https://img.shields.io/badge/Cron-Automation-green)

---

## 📌 Table des matières

- [Objectif](#-objectif)
- [Démarrage et observation d'Apache](#1️⃣-démarrage-et-observation-dapache)
- [Priorité et charge CPU](#2️⃣-priorité-et-charge-cpu)
- [Gestion des processus](#3️⃣-gestion-des-processus)
- [Automatisation du redémarrage](#4️⃣-automatisation-du-redémarrage)
  - [Création du script](#41-création-du-script)
  - [Rendre le script exécutable](#42-rendre-le-script-exécutable)
  - [Tester le script](#43-tester-le-script)
  - [Planification avec cron](#44-planification-avec-cron)
- [Vérifications et erreurs courantes](#⚠️-vérifications-et-erreurs-courantes)
- [Définitions clés](#📚-définitions-clés)
- [Résumé](#✅-résumé)

---

## 🎯 Objectif

Apprendre à gérer le service Apache sur Linux :  

- Observer et gérer les processus  
- Modifier leur priorité  
- Surveiller et tuer des processus  
- Automatiser le redémarrage via un script et cron  

---

## 1️⃣ Démarrage et observation d'Apache

```bash
# Démarrer Apache
sudo systemctl start apache2

# Identifier les processus Apache
ps aux | grep apache2

# Observer en temps réel
top
# ou
htop
````

* **Processus maître** : gère les workers
* **Workers** : traitent les requêtes web

---

## 2️⃣ Priorité et charge CPU

```bash
# Afficher priorité et nice
ps -o pid,ppid,cmd,ni,pri -C apache2

# Modifier la priorité d’un worker
sudo renice -n 10 -p <PID>

# Simuler une charge CPU
while true; do echo "charge CPU" > /dev/null; done
```

---

## 3️⃣ Gestion des processus

```bash
# Tuer un worker
sudo kill -9 <PID>

# Vérifier le relancement automatique
journalctl -xe
systemctl status apache2
```

---

## 4️⃣ Automatisation du redémarrage

### 4.1 Création du script

```bash
nano /root/apache_watchdog.sh
```

Contenu :

```bash
#!/bin/bash

if ! /usr/bin/pgrep apache2 > /dev/null; then
    echo "$(date): Apache down, restarting..." >> /var/log/apache_watchdog.log
    /bin/systemctl start apache2
else
    echo "$(date): Apache OK" >> /var/log/apache_watchdog.log
fi
```

---

### 4.2 Rendre le script exécutable

```bash
chmod +x /root/apache_watchdog.sh
```

---

### 4.3 Tester le script

```bash
/root/apache_watchdog.sh
cat /var/log/apache_watchdog.log
```

---

### 4.4 Planification avec cron

```bash
crontab -e
```

Ajouter la ligne suivante pour exécuter le script toutes les 2 minutes :

```
*/2 * * * * /root/apache_watchdog.sh
```

---

## ⚠️ Vérifications et erreurs courantes

| Erreur                      | Solution                                             |
| --------------------------- | ---------------------------------------------------- |
| Script introuvable          | Utiliser le chemin absolu `/root/apache_watchdog.sh` |
| Mauvais chemin dans crontab | Vérifier l’absence d’espaces et chemins complets     |
| Permissions insuffisantes   | Vérifier `chmod +x` et droits root                   |
| Commandes cron échouent     | Utiliser chemins complets pour toutes les commandes  |

---

## 📚 Définitions clés

* **Apache** : serveur HTTP web
* **Processus maître / workers** : centralisation et traitement des requêtes
* **PID** : identifiant d’un processus
* **nice / renice** : priorité CPU
* **kill -9** : arrêt forcé d’un processus
* **cron / crontab** : planificateur de tâches
* **systemctl / journalctl** : gestion et suivi des services

---

## ✅ Résumé

* Observation des processus Apache
* Modification de priorité CPU
* Gestion et relance de workers
* Automatisation avec script bash et cron
* Gestion des erreurs liées aux chemins, permissions et environnement cron

---

## Fichiers inclus

- `apache_watchdog.sh` : Script de supervision et redémarrage automatique d’Apache.
- `TP_Process_Linux_Automatisation_Redemarrage_Apache.pdf` : PDF complet du TP avec toutes les étapes et explications.

---
