---
description: Busca en el proyecto secretos escritos en el código y un archivo .env sin protección, y dice qué hay que revisar. Úsalo cuando el usuario pida una auditoría de seguridad, una búsqueda de secretos o una revisión antes de un commit o de un despliegue.
context: fork
background: false
---

Audita el proyecto de la carpeta actual. No cambies nada.

1. Desde la raíz del proyecto, ejecuta `bash ${CLAUDE_SKILL_DIR}/scripts/check-secrets.sh`.
2. Después ejecuta `bash ${CLAUDE_SKILL_DIR}/scripts/check-env.sh`. Ejecuta los dos scripts tal como están, sin abrirlos: solo importa lo que muestran.
3. Por cada línea candidata, abre su archivo y di si es un secreto real, un nombre de campo o un dato de prueba.

Escribe el informe en este orden:
- Las alertas, cada una con su archivo, su línea y la corrección que hace falta.
- Los candidatos que descartaste, y por qué.
- Lo que la búsqueda no cubre: otros tipos de archivos, el historial de Git, las dependencias.

Es una búsqueda por patrones: encuentra candidatos por revisar, no certifica el proyecto.
