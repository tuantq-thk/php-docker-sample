#!/bin/bash

set -e

echo "🚀 Starting full setup..."

# ================================
# 1. Ensure .env exists
# ================================
if [ ! -f ".env" ]; then
  if [ -f ".env.sample" ]; then
    echo "📄 .env not found → copying from .env.sample..."
    cp .env.sample .env
  else
    echo "❌ .env and .env.sample not found!"
    exit 1
  fi
else
  echo "✅ .env already exists"
fi

# ================================
# 2. Make scripts executable
# ================================
echo "🔧 Setting permissions..."
chmod +x generate-compose.sh
chmod +x generate-makefile.sh

# ================================
# 3. Generate config files
# ================================
echo "🛠 Generating docker-compose.yml..."
./generate-compose.sh

echo "🛠 Generating Makefile..."
./generate-makefile.sh

# ================================
# 4. Load env variables
# ================================
export $(grep -v '^#' .env | xargs)

# ================================
# 5. Build Docker images
# ================================
echo "📦 Building Docker images..."
docker compose build

# ================================
# 6. Start default PHP
# ================================
DEFAULT_PHP=${DEFAULT_PHP:-82}

echo "▶️ Starting PHP ${DEFAULT_PHP}..."
docker compose --profile php${DEFAULT_PHP} up -d

# ================================
# 7. Show URL
# ================================
PORT_VAR="APP_PORT_${DEFAULT_PHP}"
PORT=$(grep "^${PORT_VAR}=" .env | cut -d '=' -f2)

if [ -z "$PORT" ]; then
  PORT="(check .env)"
fi

echo "✅ Setup complete!"
echo "🌐 App running at: http://localhost:${PORT}"