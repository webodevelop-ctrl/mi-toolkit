# mi-toolkit

Kit de desarrollo para Claude Code: skills, agentes y hooks para generar código, revisarlo y auditar su seguridad.

## Qué trae

### Skills

| Skill                            | Qué hace                                                                                                 |
| -------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `/mi-toolkit:interview`          | Te entrevista para definir una funcionalidad y la escribe en `SPEC.md`. No escribe código.               |
| `/mi-toolkit:audit-security`     | Busca secretos escritos en el código y un archivo `.env` sin protección.                                 |
| `/mi-toolkit:scaffold-api`       | Genera las rutas REST de un recurso, con validación y tests.                                             |
| `/mi-toolkit:scaffold-component` | Genera un componente de interfaz, solo de presentación, y su test.                                       |
| `/mi-toolkit:create-migration`   | Escribe una migración SQL con `up` y `down`. No la aplica.                                               |
| `/mi-toolkit:deploy-stage`       | Despliega en staging por fases. Si el proyecto no tiene `deploy.staging.json`, solo hace una simulación. |

`interview`, `create-migration` y `deploy-stage` solo se ejecutan si escribes el comando. Claude puede usar las demás por su cuenta cuando vienen al caso.

`interview` recibe la funcionalidad como argumento, por ejemplo `/mi-toolkit:interview exportar facturas a PDF`, y anota el vocabulario del proyecto en `GLOSSARY.md`.

Crédito: `interview` se basa en ideas de los skills [`grilling`](https://github.com/mattpocock/skills/blob/main/skills/productivity/grilling/SKILL.md) y [`domain-modeling`](https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/SKILL.md) de Matt Pocock.

### Agentes

| Agente                             | Qué hace                                                    |
| ---------------------------------- | ----------------------------------------------------------- |
| `mi-toolkit:Explore`               | Busca y lee el código sin cambiar nada.                     |
| `mi-toolkit:code-reviewer`         | Revisa bugs, seguridad y legibilidad. No modifica archivos. |
| `mi-toolkit:security-auditor`      | Busca problemas de seguridad en el código.                  |
| `mi-toolkit:test-writer`           | Escribe y ejecuta los tests que faltan.                     |
| `mi-toolkit:accessibility-checker` | Revisa la accesibilidad de los componentes de la interfaz.  |

### Hooks

| Cuándo                                            | Qué hace                                                                           |
| ------------------------------------------------- | ---------------------------------------------------------------------------------- |
| Antes de escribir o editar un archivo             | Bloquea la escritura si la ruta termina en `.env`.                                 |
| Antes de `git commit`                             | Rechaza el commit si queda un `TODO` o `FIXME` en archivos JS, JSX, TS, TSX o SQL. |
| Después de escribir o editar un archivo           | Le da formato con el Prettier del proyecto.                                        |
| Cuando Claude pide permiso o espera una respuesta | Muestra una notificación del sistema.                                              |
| Cuando Claude va a terminar su turno              | Comprueba que no haya dicho que falta una parte del trabajo.                       |

## Qué necesita

- **`jq` en la computadora.** Lo usan los hooks de `.env`, de formato y de notificaciones. Sin `jq`, el bloqueo de escritura en `.env` no funciona.
  - macOS: `brew install jq`
  - Debian o Ubuntu: `sudo apt install jq`
- **Prettier instalado en el proyecto**, para el hook de formato: `npm install --save-dev prettier`. Sin él, el hook avisa después de cada edición que no aplicó el formato, pero el cambio se conserva.
- **macOS o Linux, para las notificaciones.** En macOS usan `osascript`, que ya viene con el sistema. En Linux usan `notify-send`; si no está instalado, no se muestra ninguna.

## Instalación

Dentro de Claude Code, agrega el marketplace y después instala el plugin:

```
/plugin marketplace add webodevelop-ctrl/mi-toolkit
/plugin install mi-toolkit@mis-plugins
```

### Para todo un equipo

Con el marketplace ya agregado, ejecuta esto en la terminal, desde la raíz del proyecto:

```bash
claude plugin install mi-toolkit@mis-plugins --scope project
```

El plugin queda registrado en el `.claude/settings.json` del proyecto. Haz commit de ese archivo para compartirlo. Cada persona del equipo también necesita tener agregado el marketplace, con el primer comando de la sección anterior.

## Qué se queda en cada proyecto

El plugin no incluye permisos ni servidores MCP. Cada proyecto mantiene los suyos:

- **Permisos:** en `.claude/settings.json`. El hook de `.env` bloquea la escritura, no la lectura. Para bloquear también la lectura, agrega esto en el proyecto:

  ```json
  {
    "permissions": {
      "deny": ["Read(./.env)", "Read(./.env.*)", "Read(./secrets/**)"]
    }
  }
  ```

- **Servidores MCP:** en el `.mcp.json` del proyecto.
