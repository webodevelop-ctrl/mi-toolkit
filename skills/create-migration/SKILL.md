---
description: Escribe una sola migración SQL, con una parte up y una parte down que la deshace, a partir del nombre de un cambio como create-users-table. No la aplica. Úsalo cuando haga falta cambiar el esquema de la base de datos, por ejemplo crear, modificar o eliminar una tabla, una columna o un índice.
arguments: [change]
disable-model-invocation: true
context: fork
background: false
---

Escribe la migración SQL para este cambio: $change

Nunca apliques una migración, ni esta ni otra: no ejecutes su SQL ni el comando de migraciones del proyecto. Lo único que creas es un archivo.

1. Comprueba el cambio: una sola palabra en minúsculas, con guiones, que empieza por el verbo, como `create-users-table` o `add-email-to-users`. Si falta o no tiene esa forma, no escribas nada y muestra un ejemplo correcto.
2. Lee el CLAUDE.md del proyecto. De ahí salen la carpeta de migraciones y las convenciones de nombres, tipos y claves. Si no indica la carpeta, usa la que ya contenga migraciones. Si no hay ninguna, no la inventes: detente y di qué falta.
3. Lee el esquema actual con el servidor MCP `postgres`: las tablas que toca el cambio y las relacionadas, con sus columnas, tipos, restricciones e índices. Haz solo consultas de lectura sobre el esquema, no sobre los datos de las tablas. Si el servidor no está disponible o falla, detente y dilo: no deduzcas el esquema del código ni te conectes por otro medio.
4. Lee las migraciones más recientes para seguir su formato y las que toquen las mismas tablas. Si alguna ya hace este cambio, o si el esquema ya lo tiene, no escribas nada y dilo. Si alguna parece pendiente de aplicar y afecta a este cambio, menciónala en el informe.
5. Obtén la fecha y la hora con `date +%Y%m%d%H%M%S`; no las inventes. Crea un solo archivo, `<fecha y hora>-$change.sql`, en la carpeta de migraciones. Si las migraciones existentes usan otro formato de fecha o de separador, sigue el suyo. Nunca modifiques ni sobrescribas una migración que ya exista.
6. Escribe las dos partes en el mismo archivo, con estos marcadores:

   ```sql
   -- up
   <el cambio>

   -- down
   <lo que lo deshace>
   ```

   - `-- up` hace solo el cambio pedido, sin mejoras adicionales.
   - `-- down` deshace todo lo que hace `-- up`, en orden inverso, y nada más. Si `-- up` elimina o modifica algo, `-- down` lo recupera con la definición exacta que leíste en el esquema.
   - No uses `IF EXISTS` ni `IF NOT EXISTS` para ocultar una diferencia con el esquema.
7. Si el nombre no define un detalle, como las columnas de una tabla nueva, aplica las convenciones del CLAUDE.md y del esquema y escribe lo mínimo que haga falta. No puedes preguntar durante la ejecución, así que anota cada decisión para el informe. Si el nombre admite cambios muy distintos, detente y explica las opciones.

Escribe el informe en este orden:
- La ruta del archivo y qué hacen su parte `-- up` y su parte `-- down`.
- Lo que decidiste sin que el nombre lo dijera, para que se revise.
- Los riesgos: datos que se pierden y que `-- down` no puede recuperar, bloqueos en tablas grandes, o datos existentes que pueden hacer fallar el cambio.
- Que la migración no se aplicó ni se probó, y que hay que revisarla antes de aplicarla.

Si te detuviste sin escribir el archivo, di solo por qué y qué hace falta para continuar.
