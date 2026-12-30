#!/usr/bin/env bash
# Comprueba que el archivo .env no pueda entrar en un commit.
echo "== check-env: el archivo .env =="
if [ ! -f .env ]; then
  echo "[OK] No hay ningún archivo .env en la raíz."
elif [ -e .git ] && git check-ignore -q .env; then
  echo "[OK] Git ignora .env."
elif [ -f .gitignore ] && grep -qE '^/?\.env\*?[[:space:]]*$' .gitignore; then
  echo "[OK] .env está en .gitignore."
else
  echo "[ALERTA] Existe un .env y ningún .gitignore lo cubre: entraría en el commit con todo lo demás."
fi
