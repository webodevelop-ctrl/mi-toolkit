---
description: Define una funcionalidad con una entrevista por rondas antes de escribir código. Anota el vocabulario en GLOSSARY.md y, cuando el usuario confirma, el resultado en SPEC.md.
argument-hint: "[funcionalidad]"
disable-model-invocation: true
---

Entrevista al usuario para definir esta funcionalidad: $ARGUMENTS

Si no hay ninguna funcionalidad arriba, pregunta cuál es y espera la respuesta.

No escribas código, ni siquiera después de la confirmación. Los únicos archivos que puedes crear o modificar son GLOSSARY.md y SPEC.md, en la raíz del proyecto.

## Antes de preguntar

Lee el CLAUDE.md, GLOSSARY.md y SPEC.md, si existen. Usa las palabras del glosario con el significado que ya tienen.

## Datos y decisiones

- **Un dato** se puede comprobar: qué hace hoy el código, qué dependencias hay, cómo es el esquema. No se lo preguntes al usuario: encarga la búsqueda a un subagente de solo lectura, como `mi-toolkit:Explore`, con una pregunta concreta, y pídele las rutas y las líneas que respaldan la respuesta. Que no abra archivos `.env` ni otros secretos. Si no encuentra el dato, dilo y pregunta.
- **Una decisión** es del usuario: alcance, comportamiento, prioridades, qué pasa en los casos límite. Recomienda, pero no decidas por él, ni siquiera en lo que parezca obvio. Lo que haga hoy el código es un dato, no una decisión sobre lo que debe hacer la funcionalidad.

## Las rondas

1. Haz la lista de las decisiones pendientes y de cuáles dependen de otras.
2. Busca los datos que hagan falta para plantear las que ya se pueden responder. Si una pregunta espera un dato, déjala para cuando llegue.
3. Pregunta juntas todas las decisiones que no dependan de una respuesta pendiente, y solo esas. Numéralas sin reiniciar la cuenta entre rondas. En cada una escribe la pregunta, tu respuesta recomendada y el motivo en una frase, de modo que baste un «sí» para aceptarla.
4. Termina tu turno y espera. Una pregunta sin responder sigue pendiente: no des por aceptada tu recomendación.
5. Con las respuestas, actualiza el glosario y rehaz la lista: una respuesta puede abrir preguntas nuevas o cerrar otras. Si contradice una decisión anterior, el glosario o el código, muestra la contradicción y pregunta cuál vale.

Repite hasta que no quede ninguna decisión pendiente. Pon a prueba las respuestas vagas con un ejemplo concreto o un caso límite.

## El glosario

Cuando una palabra propia del proyecto sea ambigua, tenga dos significados o compita con un sinónimo, propón una definición como una pregunta más de la ronda. En cuanto el usuario decida qué significa, escríbela en GLOSSARY.md, antes de la ronda siguiente; no las acumules para el final.

Si el archivo no existe, créalo con la primera palabra. Si ya existe, sigue su formato, conserva lo demás y corrige la entrada en vez de duplicarla. Formato por defecto:

```markdown
# Glosario

- **Palabra**: qué es, en una o dos frases. Evitar: sinónimos que no usamos.
```

Incluye solo vocabulario del proyecto: ni términos generales de programación, ni detalles de implementación, ni decisiones, que van en SPEC.md.

## La confirmación

Cuando no quede nada pendiente, muestra un resumen de lo decidido y pregunta si es correcto. No escribas SPEC.md hasta que el usuario lo confirme de forma explícita; responder la última ronda no es confirmar. Si corrige algo, vuelve a las rondas y muestra el resumen de nuevo.

Con la confirmación, escribe esto en SPEC.md, sin nada que el usuario no haya decidido o que no hayas comprobado:

```markdown
## <Funcionalidad>

Estado: definida, todavía sin construir

### Objetivo
<qué problema resuelve y para quién>

### Comportamiento
<qué hace, con sus casos límite y sus errores>

### Fuera de alcance
<lo que se decidió no hacer>

### Decisiones
<cada decisión y su motivo>

### Datos comprobados
<lo que se encontró en el proyecto, con ruta/archivo:línea>

### Criterios de aceptación
<cómo se comprueba que está terminada>
```

Si SPEC.md no existe, créalo con el título `# Especificaciones`. Si ya existe, conserva las demás funcionalidades: agrega esta al final o, si ya estaba, actualiza su sección. Omite los apartados vacíos.

Termina con las rutas de los archivos que cambiaste y detente. No empieces a construir la funcionalidad.
