# Repo nach Gitea pushen

git remote set-url origin http://localhost:3000/pzahnen/secure-container-images-test.git
git push -u origin main

# Nötige Einstellungen in Gitea vornehmen, nachdem "docker compose up -d" in woodpecker Ordner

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
In woodpecker-server/docker-compose.yml die Platzhalter ersetzen:

WOODPECKER_GITEA_CLIENT=REPLACE_WITH_GITEA_CLIENT_ID
WOODPECKER_GITEA_SECRET=REPLACE_WITH_GITEA_CLIENT_SECRET

# Zusätzlich in Woodpecker

In Woodpecker dein Repo öffnen
Settings öffnen
Secrets öffnen
Secret ghcr_username anlegen/ändern mit deinem GitHub Username
Secret ghcr_token anlegen/ändern mit deinem GitHub PAT
Speichern und Pipeline neu starten

Key-Paar erzeugen (lokal auf deinem Rechner):
export COSIGN_PASSWORD='DEIN_PASSWORT'
cosign generate-key-pair

Danach hast du zwei Dateien:

cosign.key (privat)
cosign.pub (öffentlich)
Dann den kopierten Wert aus cosign.key in Woodpecker als Secret cosign_private_key einfügen.

In Woodpecker Secrets setzen:

cosign_private_key =cosign.key
cosign_password = genau das Passwort aus Schritt 2
bei beiden Event manual erlauben

Signatur prüfen:
cosign verify --key cosign.pub ghcr.io/pzahnen/cosign-test:0.1.0

SBOM-Attestation menschenlesbar anzeigen:
cosign verify-attestation --key cosign.pub --type spdxjson ghcr.io/pzahnen/cosign-test:0.1.0 | jq -r '.payload' | base64 -D | jq '.predicate'

Provenance-Attestation menschenlesbar anzeigen:
cosign verify-attestation --key cosign.pub --type slsaprovenance ghcr.io/pzahnen/cosign-test:0.1.0 | jq -r '.payload' | base64 -D | jq '.predicate'
