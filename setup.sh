#!/usr/bin/env bash
# Uso: bash setup.sh turnos-taller
set -e
REPO="${1:-turnos-taller}"
git init -q
git add .
git commit -q -m "Repositorio de turnos del taller"
git branch -M main
gh repo create "$REPO" --public --source=. --push
gh label create turno        --color FF6A1A --description "Solicitud nueva"          --force
gh label create confirmado   --color 2EA043 --description "Turno confirmado"          --force
gh label create reprogramar  --color D29922 --description "Cambiar fecha u horario"   --force
echo "Listo. Ahora poné USUARIO/$REPO en la constante repo de la página."
