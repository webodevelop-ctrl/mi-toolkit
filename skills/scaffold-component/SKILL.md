---
description: Genera un componente de interfaz, solo de presentación, y su test a partir de un nombre. Úsalo cuando el usuario pida un componente nuevo, una parte nueva de la interfaz o el esqueleto de un componente.
argument-hint: "[ComponentName]"
arguments: [name]
---

Crea el componente $name.

1. Lenguaje: si el proyecto tiene un tsconfig.json, escribe TypeScript; si no, JavaScript.
2. Guárdalo en components/$name.tsx o en components/$name.jsx, salvo que el proyecto ya tenga sus componentes en otra carpeta.
3. Que sea solo de presentación: recibe los datos en sus props, no los busca por su cuenta y no contiene lógica de negocio.
4. Al lado, escribe su test con la herramienta de tests que ya usa el proyecto: revisa package.json y los tests que ya existen. Nunca instales una dependencia.
5. Ejecuta el test solo si el proyecto puede ejecutarlo. Si no puede, explica en una línea por qué no lo ejecutaste.
6. Termina con la lista de los archivos que creaste.

La petición completa, con los detalles que vengan después del nombre: $ARGUMENTS
