# 🧭 Navigateur Local pour la Gestion des Services non-Debian

Interface web locale sous **Flask (Python)** permettant de **détecter**, **analyser** et **gérer** les services `.service` **non installés via des paquets Debian** (`dpkg`), avec des vérifications de sécurité et des actions système (start/stop/kill).



## 🎯 Objectif du projet

Créer une interface web locale qui permet :

- 🔍 **Détecter** les services `.service` non installés via `dpkg` (donc non-Debian),
- 🧠 **Analyser** les répertoires utilisés par ces services,
- 🚨 **Vérifier** si ces services accèdent à des fichiers non autorisés,
- ⚙️ **Contrôler** les services (démarrer, arrêter, tuer les processus) via une interface utilisateur simple.



## 📁 Structure du projet

navigateur_local/
│
├── detect-services-non-debian.sh # Détection des services non-Debian
├── analyze-services.sh # Analyse des chemins utilisés par les services
├── check_access.sh # Vérification des accès non autorisés
├── services-non-debian.csv # Liste des services détectés
├── services-non-debian-dirs.csv # Répertoires autorisés par service
├── app.py # Serveur web Flask
├── venv/ # Environnement virtuel Python
└── templates/
└── services.html # Interface utilisateur HTML


## 🛠️ Technologies utilisées

| Type          | Outils / Langages                          |
|---------------|--------------------------------------------|
| Analyse Système | `bash`, `systemctl`, `lsof`, `grep`         |
| Interface Web | `Python 3`, `Flask`, `HTML`, `CSS`, `JS`, `Bootstrap` |
| Communication | Scripts shell exécutés depuis Flask via `subprocess` |



## 🚀 Installation rapide

```bash
# 1. Installer les dépendances
sudo apt update
sudo apt install python3 python3-pip python3-venv

# 2. Cloner ou créer le dossier
mkdir ~/navigateur_local
cd ~/navigateur_local

# 3. Créer un environnement virtuel
python3 -m venv venv
source venv/bin/activate

# 4. Installer Flask
pip install flask

# 5. Lancer l'application
python3 app.py

📂 Interface disponible sur : http://localhost:5000

🔧 Fonctionnalités de l'interface
Fonction	                    Description
✅ Analyse des services	        Lance analyze-services.sh pour extraire les chemins utilisés par chaque .service.
🚫 Vérification d'accès     	Utilise lsof pour détecter si les services accèdent à des fichiers hors de leurs répertoires autorisés.
🔄 Démarrer/Arrêter un service	Utilise systemctl pour contrôler le service.
💀 Tuer un processus	        kill -9 via interface (automatique ou PID manuel).


📜 Scripts inclus
detect-services-non-debian.sh

Détecte les services .service non liés à un paquet Debian.
chmod +x detect-services-non-debian.sh
dos2unix detect-services-non-debian.sh
./detect-services-non-debian.sh

analyze-services.sh

Analyse les fichiers .service détectés et extrait les chemins utilisés.
chmod +x analyze-services.sh
dos2unix analyze-services.sh
./analyze-services.sh

check_access.sh

Vérifie que les services accèdent uniquement à leurs chemins autorisés.
chmod +x check_access.sh
dos2unix check_access.sh
./check_access.sh

📸 Aperçu de l’interface
      > Liste dynamique des services non-Debian détectés
      > Boutons : Démarrer, Arrêter, Kill
      > Analyse & vérification de sécurité en un clic
      > Interface responsive avec Bootstrap
      > Kill d’un PID manuel également possible
	  
🧑‍💻 Exemple d’usage
Action	                                 Résultat attendu
🕵️ Détecter les .service non-Debian	     Génère services-non-debian.csv
📂 Analyser les chemins utilisés	     Génère services-non-debian-dirs.csv
🛑 Vérifier les fichiers accédés	     Affiche les fichiers non autorisés
🟢 Démarrer un service via l’interface	 systemctl start <service>
🔴 Arrêter un service via l’interface	 systemctl stop <service>
💀 Tuer un processus (automatique ou PID)kill -9 <pid>

🧱 Pré-requis
> OS : Debian/Linux avec systemd
> Droits sudo pour les actions système (systemctl, kill, etc.)
> Navigateur web moderne (Chrome, Firefox…)	  

🔐 Sécurité
⚠️ Attention : cette interface exécute des scripts système via un serveur web local.
Ne pas exposer en production sans sécurisation (authentification, HTTPS, sandboxing…).

🧑‍🎓 Auteur
Réalisé par Hervé D
Dans le cadre d'un projet de supervision des services non standards sous Linux
TSSR 2025

