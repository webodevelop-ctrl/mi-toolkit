#!/usr/bin/env bash
# Busca secretos escritos directamente en el código del proyecto.
echo "== check-secrets: secretos escritos en el código =="
grep -rnIiE '(api[_-]?key|secret|password|token)[[:space:]]*[:=]' \
  --include='*.js' --include='*.jsx' --include='*.ts' --include='*.tsx' \
  --include='*.json' --include='*.sql' --exclude='package-lock.json' \
  --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next \
  --exclude-dir=dist --exclude-dir=build --exclude-dir=coverage --exclude-dir=.claude .
status=$?
if [ "$status" -eq 0 ]; then
  echo "[REVISAR] Candidatos arriba: separa los secretos reales de los nombres de campos y los datos de prueba."
elif [ "$status" -eq 1 ]; then
  echo "[OK] Ningún patrón encontrado en los archivos revisados. Eso no prueba que no haya secretos."
else
  echo "[ERROR] La búsqueda no terminó: no saques ninguna conclusión."
  exit "$status"
fi
