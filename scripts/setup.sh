#!/usr/bin/env bash
set -e

# Script de setup para o ambiente Docker + Laravel
# Uso: bash scripts/setup.sh

echo "Subindo containers (se já não estiverem up)..."
docker-compose up -d

echo "Instalando dependências PHP (composer) dentro do container 'app'..."
docker-compose exec -u root app composer install --no-interaction --prefer-dist

echo "Gerando APP_KEY..."
docker-compose exec -u root app php artisan key:generate || true

echo "Rodando migrations..."
docker-compose exec -u root app php artisan migrate --force

echo "Criando link de storage (se aplicável)..."
docker-compose exec -u root app php artisan storage:link || true

echo "Setup concluído. Acesse: http://localhost:8000/categorias"
echo "Se precisar dos assets, rode 'npm install' e 'npm run dev' no host ou configure Node na imagem Docker."
