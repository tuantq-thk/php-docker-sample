#!/bin/bash

# ================================
# Author: TuanTQ
# Generate Makefile
# ================================

set -e

# 👉 Same source of truth
PHP_VERSIONS=("7.0" "7.4" "8.1" "8.2" "8.3")

OUTPUT_FILE="Makefile"

echo "🛠 Generating $OUTPUT_FILE..."

# Header
cat > $OUTPUT_FILE <<'EOF'
# ==========================================
# Author: TuanTQ
# AUTO-GENERATED MAKEFILE
# Hybrid: Static + Dynamic
# ==========================================

.PHONY: help up down build clean logs

# ================================
# HELP
# ================================
help:
	@echo "Available commands:"
	@echo "  make up                - Start all services"
	@echo "  make up php=82         - Start PHP 8.2"
	@echo "  make down              - Stop all | WARNING: This will stop all containers"
	@echo "  make build             - Build all | WARNING: This will build all containers"
	@echo "  make logs              - Show logs | WARNING: This will show logs of all containers"
	@echo "  make clean             - Remove all | WARNING: This will remove all containers and volumes"

# ================================
# BASE COMMANDS
# ================================

up:
	@if [ -z "$(php)" ]; then \
		docker compose up -d; \
	else \
		docker compose --profile php$(php) up -d; \
	fi

down:
	docker compose down

build:
	docker compose build

logs:
	docker compose logs -f

#clean:
#docker compose down -v --rmi all

# ================================
# STATIC COMMANDS
# ================================
EOF

# Generate static commands
for VERSION in "${PHP_VERSIONS[@]}"; do
  SHORT=$(echo $VERSION | tr -d '.')

  cat >> $OUTPUT_FILE <<EOF
up${SHORT}:
	docker compose --profile php${SHORT} up -d
EOF

done

echo "✅ Makefile generated successfully"