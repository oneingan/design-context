# Source Review: DDD Europe 2026 — Fowler/Evans Interview

## Resumen

- Se cierra el pendiente de disponibilidad de la entrevista mediante una revisión incremental de sus subtítulos automáticos completos; no se realizó una verificación audiovisual sistemática.
- Baseline: `design-context` **v0.6.1**, no el v0.5.0 de la revisión original.
- Nueve claims seleccionados por relevancia al framework: **8 covered, 1 needs benchmark, 0 new gap**. Disposición: **research-only / no canonical change**.
- La señal abierta es conservar el aprendizaje y el contacto humano con el modelo al delegar escritura/código. Amplía la evidencia cualitativa de `fose-13`, pero no demuestra una intervención eficaz.
- Corte de investigación cerrado el **2026-10-04**, con autorización del mantenedor para persistir la revisión, actualizar el inventario y conservar la evidencia fuera del repositorio.
- El cierre no promueve claims a reglas canónicas, no autoriza un benchmark ni cambia el estado de otras sesiones pendientes.

## Estado y autoridad

| Dimensión | Resultado de esta pasada |
|---|---|
| Disponibilidad | Grabación oficial localizada; ya no es una fuente disponible únicamente como abstract. |
| Inspección | Metadatos y lectura íntegra de la pista automática `en-orig`; 1.234 segmentos textuales. |
| Atribución | Las atribuciones individuales se infieren por los turnos y autorreferencias del diálogo, no por diarización verificada. Los claims de la matriz se atribuyen a la entrevista. |
| Conocimiento | `observed` significa que el material contiene la afirmación, no que su contenido haya sido confirmado empíricamente ni aceptado para el framework. |
| Disposición | Conservar los hogares existentes y diferir el candidato sobre comprensión hasta una evaluación con humanos. |
| Persistencia | Esta nota es source-only; metadatos, subtítulos y el dossier inicial se preservan fuera del repositorio y del core pack. |

## Fuente y baseline

- Source id existente: `dde26-evans-fowler-interview`.
- Título: *Interview with Martin Fowler and Eric Evans by Gien Verschatse — DDD Europe 2026*.
- Grabación: <https://www.youtube.com/watch?v=fndU_B5rmPE>.
- Página previamente registrada: <https://2026.dddeurope.com/program/interview-with-martin-fowler-and-eric-evans/>.
- Canal: Domain-Driven Design Europe, `UC3PGn-hQdbtRiqxZK9XBGqQ`.
- Publicación según metadatos: **2026-09-28**; no confundir con la fecha de celebración de la sesión.
- Recuperación: **2026-10-04T09:49:26Z**.
- Duración según metadatos: 2.764 s, **46:04**. Los segmentos textuales recuperados van de 00:04 a aproximadamente 45:41, incluidos música y aplausos.
- Baseline: tag `v0.6.1`, commit `c43774fe093c5d5487ed937dca81c88d0f8cb614`, tree `ce870b6d44fdbd58bf9daa7b85137f63797f7a98`.
- La lectura original se realizó con el working tree limpio y HEAD coincidente con ese tag. La persistencia documental no cambió los hogares canónicos inspeccionados.
- Rol: **calibración** de lenguaje, límites, colaboración, revisión y evolución del modelo; no nueva fuente fundacional ni sustitución de ADR 0007.

## Método y límites

Se aplicaron [source review](source-review-workflow.md) y [source ingestion](source-ingestion-workflow.md): registrar, parafrasear, buscar el hogar mínimo, clasificar y separar evidencia de aceptación. No se siguieron artículos, charlas ni referencias mencionadas por los participantes.

La grabación corresponde al nivel A de la [jerarquía existente](source-review-ddd-europe-2026.md#jerarquía-de-evidencia) como artefacto directo de la sesión. La extracción usada aquí es automática y derivada: conserva timestamps, pero puede introducir errores de palabras, nombres, negaciones o turnos. La confianza en las paráfrasis queda limitada por esa extracción. Si un cambio futuro dependiera de una formulación exacta o de quién la pronunció, debe comprobarse el pasaje audiovisual antes de aceptarlo.

La lectura abarcó toda la pista recuperada en tres bloques consecutivos, no solo resultados de búsqueda. Se seleccionaron los claims portables de la matriz y se registraron por separado los temas no importados. La clasificación `covered` expresa correspondencia estática con v0.6.1, no mejora conductual demostrada.

Una intervención de los dos ponentes, sus artículos y sus relatos posteriores no se cuentan como experimentos o corroboraciones independientes. La mención explícita del artículo de harness engineering refuerza su trazabilidad, no añade una réplica. No se midió ningún efecto sobre agentes, equipos o comprensión humana.

## Matriz fuente → claim → hogar v0.6.1 → contraprueba → respuesta

Los ids `dde26-interview-*` identifican esta revisión; no reemplazan los ids `dde26-01`–`16`. Las relaciones con `fose-*` remiten a la [auditoría anterior](v0.6.1-source-to-release-audit.md); sus límites y decisiones posteriores constan en la [evaluación v0.6.1](v0.6.1-behavioral-evaluation.md) y su [implementation brief](v0.6.1-implementation-brief.md).

| Claim id / locator | Paráfrasis portable y límite | Hogar actual | Clasificación / respuesta | Contraprueba propuesta, no ejecutada |
|---|---|---|---|---|
| `dde26-interview-01` — [03:12–05:06](https://www.youtube.com/watch?v=fndU_B5rmPE&t=192s) | El lenguaje compartido necesita scopes semánticos; una misma realidad puede tener representaciones diferentes en distintos contextos y relaciones explícitas entre ellos. No significa imponer un modelo global. | `context/principles/02-ubiquitous-language-and-naming.md` §Rules 1; `context/principles/03-bounded-contexts-and-boundaries.md` §§Principle, Boundary rules, Context relationships. | **covered → keep**. Añadir trazabilidad, no otro patrón. | Dos contextos usan la misma palabra con significados distintos: una revisión no debe fusionarlos solo por coincidencia nominal. |
| `dde26-interview-02` — [18:56–20:18](https://www.youtube.com/watch?v=fndU_B5rmPE&t=1136s) | Distinguir ideas estratégicas duraderas de detalles ligados a tecnologías/arquitecturas históricas. Es reflexión autoral, no prueba de que los patrones tácticos hayan dejado de servir. | `README.md` §§Main design inputs, Repository stance; `docs/adr/0007-agent-enable-domain-design.md` §Decision. | **covered → keep**. Neutralidad tecnológica y núcleo DDD preservados. | Rechazar una propuesta que elimine invariantes, agregados o contratos solo porque ahora genera código un LLM. |
| `dde26-interview-03` — [13:16–15:50](https://www.youtube.com/watch?v=fndU_B5rmPE&t=796s); [29:55–31:08](https://www.youtube.com/watch?v=fndU_B5rmPE&t=1795s) | Aprender desde capacidades observables mediante pasos pequeños verificables; distinguir escenarios posibles de predicciones. No importar calendarios ni una metodología obligatoria de scenario planning. | `context/principles/11-evolving-models-through-change.md` §Use evidence-sized learning cycles; `context/playbooks/01-domain-modeling-playbook.md` §Frame collaboration and knowledge provenance. | **covered → keep**. | Una expectativa sobre capacidades futuras no debe convertirse en una decisión actual sin evidencia o aceptación explícita. |
| `dde26-interview-04` — [20:18–24:29](https://www.youtube.com/watch?v=fndU_B5rmPE&t=1218s) | Construir lenguaje coherente con personas del dominio y usarlo en las interacciones con LLMs. La equivalencia entre experiencia de agentes y de desarrolladores se presenta como expectativa/hipótesis, no resultado universal. | `context/principles/02-ubiquitous-language-and-naming.md` §§Principle, Model and expressions; `context/playbooks/11-agent-ready-repository-playbook.md` §Step 4. | **covered → keep**. Relacionado con `fose-04/05`, sin reforzar sus pretensiones empíricas. | Un prompt claro no resuelve un término de negocio disputado: debe conservarse la pregunta y su aceptación humana pendiente. |
| `dde26-interview-05` — [24:56–26:01](https://www.youtube.com/watch?v=fndU_B5rmPE&t=1496s) | La salida LLM que entra en un sistema necesita validación; se describe su uso en segmentos de una pipeline. Eso no demuestra suficiencia de un schema ni ausencia de validación en software determinista. | `context/patterns/01-boundary-and-decomposition-patterns.md` §Pattern 7; `context/playbooks/10-cross-context-contract-and-anti-corruption-playbook.md` §Step 6. | **covered → keep**. Evidencia de conferencia adicional para `dde26-08` / `src-prop-026`, misma línea autoral de Evans. | Una salida bien formada pero fuera del modelo aceptado o sin evidencia requerida debe rechazarse/escalarse. |
| `dde26-interview-06` — [26:42–28:24](https://www.youtube.com/watch?v=fndU_B5rmPE&t=1602s) | Combinar guías previas y sensores posteriores, computacionales e inferenciales, favoreciendo los computacionales donde permiten verificar lo requerido. No convertir determinismo en garantía semántica. | `context/playbooks/11-agent-ready-repository-playbook.md` §Step 7; `context/review/06-agent-operability-checklist.md` §Guides, sensors, and harnessability. | **covered → keep**. Eco explícito del artículo ya revisado; relacionado con `fose-02`, no corroboración independiente. | Un linter o validador estructural no puede certificar que un criterio representa el propósito del dominio. |
| `dde26-interview-07` — [34:40–40:48](https://www.youtube.com/watch?v=fndU_B5rmPE&t=2080s) | Escribir, revisar y trabajar con código puede contribuir al aprendizaje del diseñador. Delegar producción plantea cómo conservar ese contacto. La conversación propone posibilidades y reconoce incertidumbre; no prescribe prohibir IA ni una cuota de código manual. | `context/principles/02-ubiquitous-language-and-naming.md` §Model and expressions; `context/principles/11-evolving-models-through-change.md` §Use evidence-sized learning cycles; `context/patterns/04-agent-work-orchestration-patterns.md` §§Patterns 4–5. | **needs benchmark → defer**. La intención está cubierta; falta evidencia para un criterio operativo de comprensión. Amplía la motivación de `fose-13`, no la cierra. | Un artefacto correcto y checks verdes no bastan si la persona responsable no puede explicar una decisión, un comportamiento o una consecuencia del cambio. Probarlo con una persona real y un escenario nuevo. |
| `dde26-interview-08` — [40:48–41:26](https://www.youtube.com/watch?v=fndU_B5rmPE&t=2448s) | Las modificaciones asistidas necesitan tests y otros mecanismos de verificación en los que se pueda confiar. La intervención no define independencia entre generador y oracle. | `context/playbooks/11-agent-ready-repository-playbook.md` §Step 7; `context/review/02-architecture-review-checklist.md` §Evidence and confidence. | **covered → keep**. `fose-08` continúa sin resolver: esta intervención no supera su contraprueba pendiente. | Tests derivados del mismo supuesto erróneo no deben presentarse como prueba independiente de corrección de ese supuesto. |
| `dde26-interview-09` — [44:06–45:12](https://www.youtube.com/watch?v=fndU_B5rmPE&t=2646s) | Mejorar generación de código no sustituye la comunicación con usuarios y expertos; conservar esa colaboración como foco. La afirmación de que siempre es el mayor bottleneck es una opinión, no un hecho empírico universal. | `context/playbooks/01-domain-modeling-playbook.md` §§Inputs, Frame collaboration and knowledge provenance; `README.md` §Agent enablement stance; `docs/adr/0007-agent-enable-domain-design.md`. | **covered → keep**. Refuerza la orientación de `dde26-16` sin crear un segundo núcleo de ingeniería de agentes. | Ante una perspectiva de dominio ausente, el agente no puede asumir su voz ni aceptar la decisión en su nombre. |

## Diferencia respecto a la evidencia anterior

1. **Pendiente de disponibilidad resuelto para la entrevista.** El registro histórico indicaba B, abstract/grabación no localizada. Ahora existe una grabación oficial identificable y una revisión de sus subtítulos con locators.
2. **No hay reconstrucción retrospectiva.** La revisión de septiembre fue correcta para su ventana; no se reescribe como si ya hubiese inspeccionado esta grabación.
3. **La keynote sigue siendo otro artefacto pendiente.** En 25:29–25:50 el participante describe lo que hizo en su keynote. Eso es evidencia directa de su relato en la entrevista, no inspección directa de la keynote ni de su demostración. Este corte no reaudita la disponibilidad de otras sesiones.
4. **No se elevan claims vecinos sin respaldo.** Esta entrevista no permite marcar como verificadas las distinciones `as-is`/`to-be`, Published Language, modelar frente a clasificar, ni todos los detalles atribuidos a otras sesiones o artículos.
5. **No se duplica la procedencia.** La repetición de ideas de Evans o del artículo de Böckeler no es una réplica independiente. La conversación aporta formulación situada, no mediciones nuevas.
6. **No aparece un mandato canónico nuevo.** El delta editorial es disponibilidad + trazabilidad. La hipótesis sobre comprensión conserva su estado diferido.

## Único candidato a evaluación posterior

**Pregunta:** al delegar producción de una expresión del modelo, ¿la persona responsable conserva capacidad para explicar y cuestionar la decisión y anticipar sus consecuencias?

Posibles hogares, solo si se demuestra un problema repetible: una pregunta breve en `context/review/02-architecture-review-checklist.md` o un ajuste en el handoff de `context/patterns/04-agent-work-orchestration-patterns.md`. No un principio nuevo, una cuota de trabajo manual ni una prohibición de IA.

Orientación exploratoria diferida; no es un protocolo aprobado ni ejecutado:

1. Elegir un cambio pequeño en un dominio conocido por un participante humano; congelar la tarea, evidencia de referencia y criterios antes de observar resultados.
2. Usar el handoff habitual de v0.6.1 y pedir a la persona explicar propósito, decisión, trade-off e invariante, además de razonar sobre un escenario de cambio no contenido en el resumen. Puede consultar los artefactos pertinentes: no es una prueba de memoria.
3. Contrastar con una intervención mínima de explicación/revisión activa sobre casos comparables, sin reutilizar la misma respuesta como control; registrar conocimiento previo y efectos de aprendizaje/orden.
4. Registrar errores concretos, correcciones, necesidad de volver al experto y carga de revisión. Un resumen fluido, repetir términos, tiempo o tests verdes no son por sí solos evidencia de comprensión.
5. Si la práctica actual ya funciona, conservarla. Si falla de manera repetible y una intervención mínima ayuda, formular una propuesta canónica separada. Una primera observación solo calibra el protocolo; no prueba causalidad ni generalidad.

Esta prueba requiere una persona real. Otro LLM evaluando una explicación no demuestra aprendizaje humano. Su ejecución necesita una decisión separada del mantenedor y no bloquea el cierre de disponibilidad de la entrevista.

## No importar

- Historia editorial y biográfica inicial como reglas de diseño.
- La observación sobre analysis patterns (07:07–07:40) como mandato de crear un catálogo nuevo: opinión interesante, sin ejemplos revisados ni necesidad demostrada en este corte.
- Predicciones de AGI, adopción, ganadores empresariales, infraestructuras o consumo energético como evidencia normativa.
- JEPA, fine-tuning, proveedores, prompts o una arquitectura futura como política del framework.
- La frase sobre agent/developer experience como equivalencia demostrada para todas las tareas.
- La metáfora de Markdown como código como decisión de autoridad universal de los documentos sobre otras expresiones.
- La preferencia personal por no usar un LLM al escribir como prohibición general.
- Una proporción de código manual, lectura o revisión como requisito universal.
- La referencia a la keynote como sustitución de su grabación pendiente.
- Nuevas fuentes mencionadas en el diálogo: no se siguieron sus enlaces ni se revisaron aquí.

## Evidencia preservada

Paquete local fuera del repositorio y del core pack:

`~/.local/state/design-context/source-reviews/ddd-europe-2026-fowler-evans/20261004T094926Z/`

- `intake/metadata.json`: identidad, publicación, duración y recuperación; no es transcripción.
- `intake/captions.en-orig.json3`: pista automática original, SHA-256 `bc5d93a2ac054c27f4c33dacf5910d94127a9599aff5e85377b014fdd362cbf0`.
- `intake/captions-timestamped.txt`: extracción textual local con tiempos, SHA-256 `b689c2500157f034ceeb8ca7069ff969c1bc27e088f7b4df9dcee11bcda5e07f`.
- `intake/review.md`: dossier inicial, conservado como estado histórico de la pasada de solo lectura, no como autoridad paralela a esta nota.
- `intake/evidence-manifest.json`: hashes de los cuatro artefactos anteriores, SHA-256 `70e8050b7be372ac0c514587c742f4db92ab456caa7254d59a54b35176113745`.
- `preservation.json`: procedencia de la copia; los cinco archivos de intake se verificaron byte a byte y se preservaron con acceso privado y sin bits de escritura.
- Extractor de la lectura original: `yt-dlp 2026.08.19`, obtenido mediante Nix; sin configuración del usuario, caché de yt-dlp, cookies ni descarga de vídeo. La persistencia reutiliza esos bytes, sin abrir fuentes de nuevo.

Los locators y hashes permiten reauditar la extracción; no prometen que una futura descarga de subtítulos sea idéntica. Las transcripciones permanecen fuera de Git y de la distribución del framework.

## Validación del corte

- Integridad de la evidencia original: PASS; manifiesto y cuatro artefactos coinciden con los hashes de la pasada de solo lectura.
- `tooling/run-checks.sh` mediante Nix temporal: PASS en budgets, manifests, cobertura de mapas, enlaces internos, core pack y source-ingestion boundaries.
- `git diff --check` y comprobación adicional del documento nuevo sin seguimiento Git: PASS en whitespace, nueve ids únicos, ocho `covered`, un `needs benchmark`, hogares existentes y timestamps dentro de la duración.
- Alcance: exactamente tres documentos de investigación; la matriz coincide con el dossier inicial, el inventario solo cambia su entrada DDD Europe y la revisión histórica solo añade el seguimiento fechado. Canónicos y documentos de release intactos.
- El paquete local conserva los logs en `validation/`, los documentos finales y diff en `closure/`, y sus tamaños y hashes en `manifest.json`. Es evidencia del corte documental, no de mejora conductual.
- No se ejecutaron benchmarks ni consumer trials. La revisión semántica y las contrapruebas propuestas no equivalen a resultados conductuales.

## Cierre

El mantenedor autorizó el **2026-10-04** persistir esta revisión, actualizar el inventario, preservar evidencia y cerrar este corte de investigación. La disposición es **research-only / no canonical change**: ocho claims cubiertos y una hipótesis diferida. No se detectó una contradicción que justifique revertir guía de v0.6.1 en el alcance de esta lectura.

El [inventario](source-inventory.md#ddd-europe-2026) distingue el cierre histórico de septiembre del seguimiento de la entrevista; la [revisión original](source-review-ddd-europe-2026.md) conserva su contenido histórico y enlaza este addendum. Las demás sesiones mantienen su estado pendiente, sin reauditarse aquí.

No hay cambio aceptado para `context/**`, mapas, manifests, ADRs, registro de propuestas canónicas, changelog, tags o release. La autorización de cierre documental no equivale a confirmación empírica de los claims ni a aprobación del experimento diferido.
