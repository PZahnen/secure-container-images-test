#!/bin/bash

set -e

IMAGE="ghcr.io/pzahnen/cosign-test:0.1.0"

echo "🔨 Build Docker Image..."
docker build -t $IMAGE .

echo "🔐 Login to GHCR..."
echo "$GHCR_TOKEN" | docker login ghcr.io -u "$GHCR_USERNAME" --password-stdin

echo "📦 Push Image..."
docker push $IMAGE

echo "✍️ Sign Image with Cosign..."
cosign sign --key cosign.key $IMAGE --yes

echo "✅ Done!"