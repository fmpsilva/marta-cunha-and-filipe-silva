#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
  echo "Uso: ./scripts/publicar-pdf.sh /caminho/para/apresentacao.pdf" >&2
  exit 1
fi

cp "$1" site/apresentacao.pdf
git add site/apresentacao.pdf

if git diff --cached --quiet; then
  echo "O PDF é igual ao que já está publicado; não há nada para enviar."
  exit 0
fi

git commit -m "Atualiza apresentação"
git push
