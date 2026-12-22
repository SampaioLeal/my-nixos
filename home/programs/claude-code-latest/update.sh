#!/usr/bin/env bash
# Baixa o manifest de uma versão do Claude Code (padrão: a mais recente publicada).
# Os checksums de cada plataforma ficam no manifest, então basta regravá-lo.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

BASE_URL="https://downloads.claude.ai/claude-code-releases"

VERSION="${1:-$(curl -fsSL "$BASE_URL/latest")}"

curl -fsSL "$BASE_URL/$VERSION/manifest.zst.json" --output manifest.zst.json.tmp
mv manifest.zst.json.tmp manifest.zst.json

echo "manifest atualizado para $VERSION"
