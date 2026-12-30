---
description: Genera las rutas REST de un recurso (listar, leer, crear, actualizar y eliminar), con validación y tests, a partir de su nombre. Úsalo cuando el usuario pida una API, un CRUD, endpoints o rutas nuevas para un recurso.
argument-hint: "[resource]"
arguments: [resource]
---

Crea las rutas REST del recurso $resource.

1. Antes de escribir, revisa el CLAUDE.md, package.json (o su equivalente) y las rutas que ya existan. De ahí salen el lenguaje, el framework, la organización de carpetas, los nombres y el formato de las respuestas y de los errores.
2. Datos: usa la capa de datos que ya exista o, si no hay, la conexión a la base de datos que describe el CLAUDE.md. Nunca inventes una conexión, un esquema, unas credenciales ni un almacenamiento en memoria que la sustituya.
3. Si falta el framework, o no hay ni capa de datos ni conexión descrita, no escribas nada: di qué falta y pregunta cómo seguir.
4. Toma los campos del recurso del modelo, del esquema o de la petición. Si no aparecen en ninguno, pregúntalos.
5. Si ya hay rutas o archivos para este recurso, léelos y agrega solo lo que falte. Nunca sobrescribas un archivo sin haberlo leído.
6. Escribe las cinco operaciones, con el recurso en plural en la URL salvo que el proyecto use otra convención, y registra las rutas donde el proyecto registra las demás:

   | Operación | Ruta | Éxito | Errores |
   | --- | --- | --- | --- |
   | Listar | `GET /<recursos>` | 200, con una lista vacía si no hay datos | 400 si un parámetro no es válido |
   | Leer | `GET /<recursos>/:id` | 200 | 400, 404 |
   | Crear | `POST /<recursos>` | 201, con el recurso creado y la cabecera `Location` | 400, 409 si hay un conflicto |
   | Actualizar | `PATCH /<recursos>/:id`, o `PUT` si es lo que usa el proyecto | 200, con el recurso actualizado | 400, 404, 409 si hay un conflicto |
   | Eliminar | `DELETE /<recursos>/:id` | 204, sin cuerpo | 400, 404 |

   Si el proyecto ya usa otro código para el mismo caso (por ejemplo, 422 para los datos no válidos), sigue el del proyecto.
7. Valida el id, los parámetros y el cuerpo antes de tocar los datos, con la herramienta de validación del proyecto o, si no hay, con comprobaciones propias. Acepta solo los campos conocidos: el cliente no puede fijar el id ni otros campos que genere el servidor. Usa consultas parametrizadas y no muestres detalles internos en los errores.
8. Si las demás rutas exigen autenticación o permisos, aplica lo mismo a estas. Si no queda claro si deben ser públicas, dilo al terminar.
9. Escribe los tests con la herramienta que ya usa el proyecto y donde el proyecto los guarda. Cubre el caso correcto de cada operación, los datos no válidos y el recurso que no existe. Nunca los ejecutes contra una base de datos que no sea de pruebas.
10. Nunca instales una dependencia. Si el proyecto no tiene herramienta de tests, usa la que incluya el lenguaje; si tampoco hay, no escribas los tests y dilo.
11. Ejecuta los tests solo si el proyecto puede ejecutarlos. Si no puede, explica en una línea por qué no los ejecutaste.
12. Termina con la lista de las rutas y la de los archivos que creaste o modificaste.

La petición completa; todo lo que venga después del nombre del recurso son instrucciones adicionales, que tienen prioridad sobre las convenciones de arriba, pero no permiten inventar una conexión ni instalar dependencias: $ARGUMENTS
