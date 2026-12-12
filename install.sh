#!/usr/bin/env bash
# vue-claude-devkit — instalador
# Uso (na raiz do repositório, ou numa pasta vazia para começar do zero):
#   curl -fsSL https://raw.githubusercontent.com/Denvx/vue-claude-devkit/main/install.sh | bash
# Para só baixar o arquivo, sem abrir o Claude Code:
#   curl -fsSL .../install.sh | NO_LAUNCH=1 bash

set -euo pipefail

REPO="Denvx/vue-claude-devkit"
BRANCH="main"
FILE="SETUP-FRONTEND-CLAUDE-CODE.md"
RAW="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
PROMPT="Read ${FILE} and execute all phases."

echo "vue-claude-devkit"
echo "---------------------"

if [ -f frontend/package.json ]; then
  echo "✓ Projeto encontrado em frontend/. O setup vai configurar essa pasta."
elif [ -f package.json ]; then
  echo "! Projeto na raiz. O setup vai perguntar se pode mover para frontend/."
else
  echo "✓ Pasta sem projeto. O setup vai criar o projeto Vue em frontend/."
fi

if [ -f "$FILE" ]; then
  echo "! $FILE já existe. Vou sobrescrever com a versão mais recente."
fi

curl -fsSL "${RAW}/${FILE}" -o "$FILE"
echo "✓ $FILE baixado."

if ! command -v claude >/dev/null 2>&1; then
  echo "! Claude Code não encontrado. Instale: https://code.claude.com"
  echo "  Depois rode: claude \"${PROMPT}\""
  exit 0
fi

if [ "${NO_LAUNCH:-0}" = "1" ]; then
  echo "Próximo passo: claude \"${PROMPT}\""
  exit 0
fi

echo "→ Abrindo o Claude Code para executar o setup..."
exec claude "${PROMPT}" < /dev/tty
