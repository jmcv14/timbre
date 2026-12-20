# Timbre · una asistente en español para Claude Code

**Le hablas a una sola persona, Timbre, y ella hace el trabajo.** Entiende tu pedido, lo planea, lo programa, lo prueba y deja anotado lo aprendido en una memoria ordenada (una bóveda de Obsidian que mejora con cada tarea). **Solo llama a especialistas cuando conviene:** para trabajo realmente en paralelo, una revisión de seguridad con ojos frescos, investigar a fondo, o marketing, textos y videos. Tiene 11 a la mano: requisitos, UX, frontend, backend, base de datos, servidores, seguridad, QA, marketing, videos y textos.

Está hecho para gastar pocos tokens, no repetir preguntas y no perder decisiones, y todo funciona en español.

> **2.2.0**. El riesgo manda incluso en cambios mínimos. La revisión cubre commits y archivos pendientes. [Cambios](CHANGELOG.md).

## Actualizar un proyecto existente

Tras actualizar el plugin, ejecuta `/timbre:actualizar` en cada proyecto. En instalación manual, desde el repositorio actualizado, usa `bash scripts/instalar.sh --actualizar "/ruta/al proyecto"`. Requiere Bash y Git. Reinicia Claude Code al terminar.

El actualizador reconoce originales de 2.1.0 por contenido y ruta, y guarda una copia antes de reemplazarlos en `.timbre-respaldo.*` dentro del proyecto. Mantén ese directorio fuera de tus commits. Conserva notas, configuración y personalizaciones. El código 2 indica que debes comparar archivos pendientes antes de continuar, incluso si solo cambiaron los finales de línea. Las versiones antiguas desconocidas también requieren fusión manual.

[![Licencia MIT](https://img.shields.io/badge/licencia-MIT-green.svg)](LICENSE) · [Cómo contribuir](CONTRIBUTING.md) · [English summary](README.en.md)

## Empieza en 1 minuto

Abre Claude Code en la carpeta de tu proyecto y escribe estos comandos, uno por uno:

```text
/plugin marketplace add jmcv14/timbre
/plugin install timbre@timbre
/timbre:instalar
```

- El primero agrega la «tienda» de Timbre; el segundo instala el plugin desde ahí; el tercero copia las plantillas a tu proyecto.
- **En la app de escritorio de Claude** el primer comando abre una ventana: dale «Agregar» y el plugin queda instalado. Sáltate el segundo y sigue con `/timbre:instalar`.

Luego **cierra Claude Code, ábrelo otra vez en la misma carpeta y escribe «Hola Timbre»**. Ella se presenta y te ofrece armar el mapa de tu proyecto (se hace una sola vez). Desde ahí le pides todo en español normal.

> **¿Tienes el plan Pro?** Timbre viene configurada con `opus` y esfuerzo alto, que piensa mejor pero gasta más. Si sientes que la cuota se va rápido, escribe `/model sonnet`: sigue funcionando bien y gasta menos.

¿Algo no funcionó? Mira [Preguntas frecuentes](guias/preguntas-frecuentes.md) o [abre un reporte](https://github.com/jmcv14/timbre/issues/new/choose).

---

## ¿Qué problema resuelve?

Si usas Claude Code en un proyecto que crece, seguro te pasó:

- **Se gasta el plan en leer.** El modelo recorre carpetas y archivos enormes «por si acaso».
- **Se olvidan las decisiones.** Dijiste hace dos semanas que el plan gratis tiene 300 productos y hoy te lo vuelven a preguntar o, peor, se lo inventan.
- **Un solo agente hace de todo.** Diseña, programa, revisa seguridad y escribe el texto de la tienda con el mismo criterio.
- **La documentación se repite en tres lugares** y ninguno está al día.

Timbre lo resuelve con una idea simple: **una asistente que hace el trabajo con todo el contexto en la cabeza, una bóveda de notas como memoria ordenada y especialistas que llama solo cuando conviene**.

## Cómo funciona

```mermaid
flowchart LR
    U([Tú]) --> T[Timbre<br/>entiende, hace, prueba y anota]
    N[(notas/ en Obsidian<br/>docs/mapa/)] -.contexto.- T
    T -.solo si conviene.-> E{{Especialistas}}
    E --> E1[En paralelo:<br/>piezas independientes]
    E --> E2[Ojos frescos:<br/>Candado revisa seguridad]
    E --> E3[Investigar<br/>en la web o en muchos archivos]
    E --> E4[Otra especialidad:<br/>marketing, textos, videos]
    E --> E5[Diseño con Fable<br/>si tú lo apruebas]
    E1 & E2 & E3 & E4 & E5 -.devuelven un resumen.-> T
    T --> U
```

1. **Le hablas solo a Timbre.** Corre en tu sesión principal con el modelo más capaz y esfuerzo alto. Ella hace el trabajo: no pasa tu pedido de mano en mano.
2. **Ella clasifica el pedido en tres niveles.** El nivel no decide cuántos agentes llama, decide cuánto cuidado pone:

   | Nivel | Cuándo | Cómo trabaja |
   |---|---|---|
   | **0 · Directo** | Consulta que las notas responden o una línea sin riesgo | Timbre, directo |
   | **1 · Rápido** | Ajuste local de bajo riesgo con causa conocida | Timbre, directo |
   | **2 · Grande o riesgosa** | Datos personales, login, permisos, dinero, secretos, seguridad, archivos subidos, servidores, producción, esquema, borrado, costos, funciones nuevas, varias áreas o dudas de riesgo | Tarjeta, plan, pruebas y revisión de Candado cuando corresponde |

3. **Delega solo en estos casos:**
   - **piezas independientes en paralelo** (por ejemplo, la API y la app con un contrato fijo);
   - **una revisión con ojos frescos:** Candado revisa seguridad con el código, no con las conclusiones de Timbre;
   - **investigar en la web o en muchos archivos** sin llenar el contexto;
   - **otra especialidad:** marketing, textos o videos (Bocina, Plumita, Claqueta);
   - **diseño con Fable**, si tú lo apruebas.

   Nunca «por si acaso» ni para que alguien opine.
4. **Al delegar**, carga el protocolo `delegar`. Solo Timbre escribe en la tarjeta. Los escritores paralelos requieren worktrees independientes verificados. Si no puede aislarlos, trabaja en serie. Candado tiene solo Read, Grep y Glob. Recibe de Timbre los parches desde el inicio de la tarea, cambios preparados y sin preparar, y archivos nuevos. Una revisión obligatoria incompleta bloquea el cierre. Son instrucciones de coordinación, no controles externos de Git.
5. **Nadie adivina.** Si falta un requisito, Timbre lo busca en las notas y, si no está, te pregunta a ti. Tu respuesta queda guardada para que no te lo vuelvan a preguntar.
6. **En las tareas grandes queda una tarjeta** (`notas/equipo/AAAA-MM-DD-tarea.md`) con requisitos, plan y lo hecho. Si delegó, Timbre registra los mensajes de cada agente con su color e ícono en Obsidian, y hay una **Sala del equipo** animada para verlos «hablar».
7. **Al terminar, cada cosa se anota en un solo lugar:**
   - el detalle técnico, en la ficha del área (`docs/mapa/`);
   - la decisión, en una línea en `notas/decisiones.md`;
   - lo global, en `AGENTS.md`.

   Así las notas mejoran con cada tarea en vez de pudrirse.
8. **Cuida tu cuota.** Cuando la sesión se acerca a unos 200.000 tokens de contexto, antes de un cambio grande o de un pedido sin relación, Timbre deja un traspaso corto y te pide seguir en una sesión nueva: cada mensaje vuelve a leer todo el contexto y una sesión larga gasta mucho más.

## Los especialistas

Son opcionales: Timbre los llama solo cuando conviene (ver arriba). Lupa sigue disponible si pides requisitos o documentación, Bichito para pruebas grandes y Pincelina para revisar una pantalla nueva.

| Personaje | id | Qué hace | Modelo · esfuerzo · turnos |
|---|---|---|---|
| 🛎️ **Timbre** | `recepcion` | Asistente: entiende, hace, prueba, anota y decide cuándo llamar a alguien | el más capaz · high (tu sesión) |
| 🔍 **Lupa** | `analista-funcional` | Requisitos, criterios de aceptación, huecos de análisis; notas y mapa si lo pides | sonnet · medium · 12 |
| 🎨 **Pincelina** | `ux-ui` | Flujos, pantallas y estados antes de programar; revisa que se vea como se definió | sonnet · medium · 12 (**fable** si tú lo apruebas) |
| 📱 **Pixelito** | `frontend` | Pantallas, componentes, navegación, estado del cliente | sonnet · medium · 25 |
| 🔩 **Tuerca** | `backend` | API, servicios, validaciones, reglas de negocio, integraciones | opus · medium · 25 |
| 🗄️ **Baúl** | `bbdd` | Esquema, migraciones, índices, consultas | sonnet · medium · 15 |
| 🔌 **Enchufe** | `servidores` | Despliegue, CI/CD, variables, logs, respaldos, costos | haiku · medium · 12 |
| 🔒 **Candado** | `seguridad` | Revisión con ojos frescos: datos de usuarios, login, permisos, pagos, archivos (no edita código) | opus · medium · 10 |
| 🐞 **Bichito** | `qa` | Pruebas grandes contra los criterios, casos borde, errores reportados | sonnet · medium · 20 |
| 📣 **Bocina** | `marketing` | Público, competencia, precios, lanzamiento, métricas, briefs | sonnet · medium · 15 |
| 🎬 **Claqueta** | `videos` | Guiones, storyboards, textos en pantalla | haiku · medium · 8 |
| ✒️ **Plumita** | `copywriter` | Textos de tiendas de apps, redes, correos, notificaciones | sonnet · medium · 8 |

Los modelos se asignan por costo y dificultad:
- `opus` solo donde un error sale caro: backend y seguridad;
- `haiku` donde el trabajo es más mecánico: servidores y guiones;
- `sonnet` para el resto.

Todo se cambia en una línea.

**Diseño con Fable.** Fable es el modelo más capaz de Anthropic y el que mejor resuelve un concepto visual. Cuesta el doble que `opus` y unas cuatro veces `sonnet`, así que Pincelina no lo usa siempre:
- trabaja en `sonnet` para revisar lo implementado, definir estados y hacer ajustes;
- cuando pides **propuestas de diseño, una pantalla nueva con peso visual, un rediseño, una identidad o una landing**, Timbre **te recomienda** Fable y **tú decides**: «Jefe, esto pinta para Fable (mejor diseño, cuesta unas 4 veces más). ¿Lo hago con Fable o con sonnet?»;
- si dices que sí, la llama con `fable` solo para esa tarea, y ella te entrega 2 o 3 direcciones distintas con su recomendación;
- también puedes pedirlo directo: «hazlo con Fable»;
- Fable nunca se usa sin tu visto bueno, y **Pixelito siempre implementa en `sonnet`**.

## Requisitos

- **[Claude Code](https://code.claude.com)** reciente. `omitClaudeMd` en los agentes necesita la versión 2.1.271 o posterior.
  Para ver tu versión escribe `claude --version` en la terminal; para actualizar, `claude update`.
- Un plan de Claude con Claude Code (Pro o Max). Con Pro, usa `/model sonnet` para cuidar la cuota. Si tu plan no incluye `opus`, díselo a Timbre: llamará a Tuerca y Candado con `sonnet`.
- **[Obsidian](https://obsidian.md)** (opcional pero recomendado) para ver las notas y las tarjetas con colores.

## Instalación

### Opción A · como plugin (recomendada)

Dentro de Claude Code, en tu proyecto:

```text
/plugin marketplace add jmcv14/timbre
/plugin install timbre@timbre
/timbre:instalar
```

- Los dos primeros comandos agregan este repositorio como catálogo e instalan los 11 agentes y las skills.
- `/timbre:instalar` copia a tu proyecto las plantillas de Timbre, el mapa y la bóveda, **sin pisar nada que ya exista**.

Después **cierra Claude Code y ábrelo otra vez** en la misma carpeta para que cargue a Timbre, y escribe «Hola Timbre». Ella te ofrece armar el mapa del proyecto. Si prefieres hacerlo directo, escribe `/timbre:armar-mapa`: recorre tu proyecto una sola vez y te pregunta antes de escribir.

### Opción B · copiando archivos (sin plugin)

```bash
git clone https://github.com/jmcv14/timbre.git
bash timbre/scripts/instalar.sh /ruta/a/tu/proyecto
```

En Windows:

```powershell
git clone https://github.com/jmcv14/timbre.git
powershell -ExecutionPolicy Bypass -File timbre\scripts\instalar.ps1 -Destino "C:\ruta\a\tu\proyecto"
```

El script copia los agentes a `.claude/agents/` y las skills a `.claude/skills/` (sin el prefijo `timbre:`), junto con las plantillas. Luego abre Claude Code en tu proyecto y escribe «Hola Timbre» (o `/armar-mapa` para armar el mapa directo).

### Skills recomendadas (opcional, 2 minutos)

Algunos agentes rinden mejor con skills oficiales de Anthropic: diseño de interfaces, y documentos Word, PDF, PowerPoint y Excel. No vienen copiadas aquí porque no son nuestras, pero se instalan desde su catálogo oficial:

```text
/plugin install frontend-design@claude-plugins-official
/plugin marketplace add anthropics/skills
/plugin install document-skills@anthropic-agent-skills
```

Los agentes las usan solo si están instaladas. Detalles, extras y qué agente usa cada una: [guias/skills-recomendadas.md](guias/skills-recomendadas.md).

## Tus primeros 10 minutos

1. Instala (opción A o B), cierra y vuelve a abrir Claude Code.
2. Escribe «Hola Timbre» y acepta armar el mapa. Te propone las áreas de tu proyecto (por ejemplo «Cuenta y sesión», «Pagos», «Búsqueda»): confírmalas.
3. Dile 3 a 5 reglas que ya tengas claras: «Anota esta regla: los precios van sin decimales». Quedan en `notas/decisiones.md`.
4. Pídele algo de verdad. Por ejemplo: «El botón de guardar del perfil no hace nada». Te dirá qué nivel eligió y lo hará ella.
5. Opcional: abre `notas/` como bóveda en Obsidian y activa el fragmento CSS `equipo-timbre` (Ajustes › Apariencia › Fragmentos CSS) para ver las tarjetas con colores.

## Cómo hablarle a Timbre

Háblale normal, en español. Algunas órdenes útiles:

| Quieres… | Dile |
|---|---|
| Un arreglo rápido | «El botón de guardar del perfil no responde» |
| Una función nueva (tarea grande) | «Quiero que los usuarios puedan guardar favoritos» |
| Pedir más revisión | «Hazlo como nivel 2» |
| Que delegue más | «Que Candado revise esto» · «Hazlo en paralelo con Tuerca y Pixelito» |
| Seguir tras una sesión larga | «Hola Timbre, sigue con el traspaso de hoy» |
| Consultar algo ya decidido | «¿Qué decidimos sobre el plan gratis?» |
| Registrar una regla | «Anota esta regla: los precios se muestran sin decimales» |
| Solo un especialista | «Pásale a Candado el login para que lo revise» · «Que Bocina me arme el brief del lanzamiento» |
| Ver cómo va una tarea | «¿Cómo va la tarjeta de favoritos?» |
| Cerrar y documentar | «Cierra la tarea» |
| Ordenar las notas | «Arma el mapa» · «Revisa el equipo» |

Si un agente tiene dudas, Timbre te las junta en **un solo mensaje** (máximo 3 preguntas, con opciones cuando se puede).

## Skills (comandos)

| Comando | Para qué |
|---|---|
| `/timbre:instalar` | Copia las plantillas a tu proyecto sin pisar nada. Una vez por proyecto. |
| `/timbre:armar-mapa [área]` | Recorre el proyecto y llena `AGENTS.md`, `docs/mapa/` y `notas/equipo/00-mapa.md`. Con un área, solo esa ficha. |
| `/timbre:nueva-tarea <nombre>: <pedido>` | Crea la tarjeta de una tarea grande (nivel 2) con tu pedido como primer mensaje. |
| `/timbre:cerrar-tarea [tarjeta]` | Lista de cierre: cada cosa en un solo lugar, límites de tamaño, tarjeta cerrada. |
| `/timbre:revisar-equipo` | Revisión semanal: tamaños, duplicados, fichas sin índice, tarjetas olvidadas. |
| `/timbre:publicar-app [tema]` | Lista probada para publicar en Google Play y App Store: revisión en el calendario, cuentas, permisos, push, compras, capturas, OTA y prueba final. Timbre la usa sola cuando le preguntas por las tiendas. |

Con la opción B, los mismos comandos van sin prefijo: `/armar-mapa`, `/cerrar-tarea`…

### Comandos de Claude Code que te sirven con Timbre

| Comando | Para qué |
|---|---|
| `/effort medium` · `/effort high` | Baja el esfuerzo de Timbre en días de cosas pequeñas; súbelo para tareas grandes |
| `/clear` | Antes de un tema nuevo sin relación con el anterior |
| `/usage` | Ver cuánto llevas gastado |
| `/agents` | Ver y editar los agentes |
| `/plugin` | Actualizar o quitar el plugin |

## Qué queda en tu proyecto

```text
tu-proyecto/
├── CLAUDE.md                 ← conecta a Timbre: @AGENTS.md y @.claude/equipo.md
├── AGENTS.md                 ← índice corto (≤ 18 KB): stack, carpetas, área → ficha, reglas globales
├── sala-del-equipo.html      ← los agentes «hablando» en vivo
├── .claude/
│   ├── equipo.md             ← quién es Timbre y cómo coordina
│   ├── settings.json         ← modelo y esfuerzo de Timbre
│   ├── agents/  (opción B)   ← los 11 especialistas
│   └── skills/  (opción B)   ← los comandos
├── docs/
│   ├── MAPA.md               ← índice de fichas técnicas
│   └── mapa/<area>.md        ← una ficha por área (≤ 40 KB): archivos, flujo, reglas, trampas
└── notas/                    ← bóveda de Obsidian
    ├── decisiones.md         ← una línea por decisión, la más reciente arriba
    ├── pendientes.md
    └── equipo/
        ├── 00-mapa.md        ← tema → ficha → notas → agente (lo leen todos primero)
        ├── README-equipo.md
        ├── _plantilla-tarjeta.md
        └── AAAA-MM-DD-tarea.md
```

## Las 8 reglas que lo hacen barato

1. **Obsidian primero.** El mapa dice dónde está cada cosa. Nadie recorre carpetas a ciegas.
2. **Timbre hace el trabajo.** Un agente arranca de cero y parte el contexto; se llama solo cuando aporta algo que ella no puede.
3. **Encargos completos.** Cuando delega, el agente lee solo lo que Timbre le pasa.
4. **Dos búsquedas y pregunta.** Si no aparece en dos intentos, se pregunta en vez de seguir gastando.
5. **Revisores solo cuando aplica.** Candado, si hay datos de usuarios o dinero.
6. **Un solo lugar por cosa.** Nada se escribe tres veces.
7. **Límites por tamaño.** `AGENTS.md` ≤ 18 KB porque se carga en cada sesión; cada ficha ≤ 40 KB.
8. **Sesiones cortas.** Cerca de 200.000 tokens de contexto, Timbre deja un traspaso y seguimos en una sesión nueva.

## Personalizar

- **Modelo o esfuerzo de un agente:** las líneas `model:` y `effort:` de su archivo.
- **Modelo de Timbre:** `.claude/settings.json`.
- **Nombre y personalidad:** el cuerpo de cada agente y `.claude/equipo.md`. Timbre le dice «jefe» al usuario; cámbialo si quieres.
- **Idioma o variante:** los agentes escriben en «español cercano». Si tu equipo habla otra variante (México, España, Argentina…), dilo en `AGENTS.md`.
- **Agregar un agente:** mira [guias/crear-un-agente.md](guias/crear-un-agente.md).
- Todo lo demás: [guias/personalizar.md](guias/personalizar.md).

## Guías

- [Cómo funciona por dentro](guias/como-funciona.md): niveles, cuándo delega, cómo delega, tarjeta, traspaso y cierre.
- [Personalizar](guias/personalizar.md): modelos, nombres, idioma, límites y stack.
- [Skills recomendadas](guias/skills-recomendadas.md): diseño, documentos y extras oficiales, con sus comandos.
- [Crear un agente](guias/crear-un-agente.md): la anatomía de un agente, paso a paso.
- [Preguntas frecuentes](guias/preguntas-frecuentes.md).
- [Ejemplo completo de una tarea de nivel 2](ejemplos/tarjeta-nivel-2.md): Timbre la hace y delega solo una pieza en paralelo y una revisión de seguridad.

## Contribuir

Timbre es de la comunidad. Puedes:
- proponer un agente nuevo;
- mejorar uno existente;
- traducirlo a otra variante del español;
- compartir una skill que te ahorre tiempo;
- contar cómo te fue.

Lee [CONTRIBUTING.md](CONTRIBUTING.md) para empezar. Las primeras contribuciones son bienvenidas.

## Licencia

[MIT](LICENSE): úsalo, cámbialo y compártelo, también en proyectos comerciales.
