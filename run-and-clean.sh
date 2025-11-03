#!/bin/bash

# Nome da imagem
IMAGE_NAME="secrets"

echo "🏗️  Building Docker image..."
docker build -t $IMAGE_NAME .

if [ $? -ne 0 ]; then
    echo "❌ Build failed!"
    exit 1
fi

echo ""
echo "🚀 Running container..."
docker run --env-file .env $IMAGE_NAME

echo ""
echo "🧹 Cleaning up..."

# Para e remove todos os containers da imagem
echo "  - Removing containers..."
docker ps -a --filter "ancestor=$IMAGE_NAME" -q | xargs -r docker rm -f

# Remove a imagem
echo "  - Removing image..."
docker rmi $IMAGE_NAME

# Remove imagens dangling (não taggeadas)
echo "  - Removing dangling images..."
docker image prune -f

echo ""
echo "✅ Done!"
