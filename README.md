# Cosign

Cosign selbst erstellen als erstes und beide Umgebungsvariablen setzen (cosign generate-key-pair)

Und verifizieren: cosign verify --key cosign.pub ghcr.io/pzahnen/cosign-test:0.1.0

# Repo nach Gitea pushen

git remote set-url origin http://localhost:3000/pzahnen/secure-container-images-test.git
git push -u origin main

# Nötige Einstellungen in Gitea vornehmen

In Gitea OAuth-App erstellen

Öffne Gitea: http://localhost:3000

Login mit deinem User

Gehe zu:
Settings → Applications → Manage OAuth2 Applications

Klicke New OAuth2 Application

Fülle aus:

Name: z. B. woodpecker-local
Redirect URI: http://localhost:8000/authorize
Speichern

Danach zeigt Gitea dir:

Client ID
Client Secret
Diese beiden Werte kopierst du.
In docker-compose.yml eintragen
In woodpecker-server/docker-compose.yml und woodpecker-server/docker-compose.yml die Platzhalter ersetzen:

WOODPECKER_GITEA_CLIENT=REPLACE_WITH_GITEA_CLIENT_ID
WOODPECKER_GITEA_SECRET=REPLACE_WITH_GITEA_CLIENT_SECRET
