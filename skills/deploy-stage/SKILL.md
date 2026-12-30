---
description: Despliega el proyecto en su entorno de staging, por fases, y se detiene en el primer control que falla. Es una simulación si el proyecto no tiene deploy.staging.json.
disable-model-invocation: true
allowed-tools: Bash(git *)
---

Despliega este proyecto en staging, fase por fase. Detente en la primera fase que falle y di por qué.

Instrucciones adicionales del usuario, si las hay: $ARGUMENTS

## Fase 0: el destino
- Lee deploy.staging.json en la raíz del proyecto: la imagen, el contenedor, el puerto, el host de la base de datos y un bloque env opcional.
- Si ese archivo no existe, es una SIMULACIÓN. Haz solo controles de lectura; no escribas nada, no hagas commit ni push, no despliegues. Para cada fase siguiente, di qué haría.
- Nunca leas .env ni otro archivo de secretos. Si una fase necesita secretos, detente y pídelos.

## Fase 1: controles previos
- `git status --porcelain` no muestra nada: no hay cambios sin commit.
- `git remote -v` muestra un origin.
- Invoca el skill audit-security (su nombre puede llevar el prefijo de un plugin, como mi-toolkit:audit-security). Cualquier alerta detiene el pipeline.

## Fase 2: imagen y CI
- Escribe un Dockerfile y un workflow de CI adaptados al proyecto: instala a partir del lockfile, ejecuta el linter y los tests antes del build, e inicia una base de datos temporal solo si los tests la necesitan.
- Si el proyecto tiene guardada una receta de ejecución o de verificación, síguela. Haz el build de la imagen, iníciala en local, comprueba que responde y después elimínala.
- Haz un commit con estos archivos.

## Fase 3: push y CI
- Haz push de la rama actual a origin y espera el resultado de la CI para ese commit exacto. Si no está en verde, detén el pipeline.

## Fase 4: despliegue
- Solo con todo en verde, y con el visto bueno del usuario si pidió darlo, despliega en el destino declarado en la fase 0.
- Nunca elimines una base de datos ni borres sus datos.

## Resumen
Termina con una línea por fase: hecha, lo que haría (simulación), omitida o detenida, y por qué.
