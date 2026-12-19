#!/usr/bin/env bash
set -euo pipefail

removed=false
for CONTAINER in physical-ai-practice-2-gpu physical-ai-practice-2-cpu; do
  if docker inspect "$CONTAINER" &>/dev/null; then
    docker rm -f "$CONTAINER"
    echo "Контейнер '$CONTAINER' удалён."
    removed=true
  fi
done

if ! $removed; then
  echo "Контейнеры Практики 2 не найдены."
fi
