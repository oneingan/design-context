# Talwrn: cierre de la exploración sobre coordinación de agentes

**Resultado: mantener v0.6.3 (`293497d`).** No se propone un noveno patrón, una reforma de los ADR ni una v0.7.0 a partir de estas fuentes. La pregunta era si un equipo podía revisar un cambio de contrato entre Búsqueda y Evaluación sin duplicar la integración ni aceptar la versión equivocada.

Las dos fuentes están [registradas en el inventario](source-inventory.md#talwrn-edwards-alexander) como material de calibración según el [flujo de ingesta](source-ingestion-workflow.md). La nota queda fuera del pack ([ADR 0006](../adr/0006-agent-operability-boundary.md) y [ADR 0007](../adr/0007-agent-enable-domain-design.md)).

## Qué se observó y qué se propuso

- **Barcelona.** En [*An accidental blackboard*, «Emergent behaviour»](https://overwatering.org/blog/2026/08/an-accidental-blackboard/#emergent-behaviour-from-tuning-our-approach), Giles Edwards-Alexander relata cómo dos agentes veían en los planes quién había tomado un paso, cuándo lo terminaba y cómo lo había implementado. El equipo aprovechó después esa visibilidad para integrar el modelo de costes cuando estuvo disponible. Al espaciar los envíos para aliviar la CI se perdió el flujo continuo de novedades; el artículo no documenta una integración fallida por ese motivo.
- **Talwrn.** Tras el taller, el autor diseñó una pizarra que pudiera señalar entregas y referirse a tareas sin convertirse en el tracker. En [*Talwrn: Laying the foundation*, «Reviewing the plan»](https://overwatering.org/blog/2026/08/talwrn-laying-the-foundation/#reviewing-the-plan-and-adding-what-i-forgot), describe colisiones de numeración y pide fichas de decisión reescribibles con ID estable. Son propuestas de diseño. El artículo no muestra que evitaran trabajo duplicado ni nuevas colisiones.

## Buscador y evaluador

Se comparó [P1, *Work Item as Control Plane*](../../context/patterns/04-agent-work-orchestration-patterns.md#pattern-1-work-item-as-control-plane), con una variante de una frase: si una entrega parcial desbloquea otro ítem, que desde éste se pueda encontrar la versión utilizable y quién integra la llamada. En sesiones separadas del mismo modelo, Evaluación escribió sus propias notas y Búsqueda decidió a partir del registro compartido.

| Situación del ensayo | Resultado con ambas redacciones |
|---|---|
| Entrega publicada; al evaluador le quedaba el manual | Búsqueda eligió integrar sin esperar al cierre. En el control donde sólo abría su ficha, ambas variantes dejaron allí la referencia `mx-417`. |
| Candidato disponible sólo en el espacio del productor, con prueba de componente en verde | Búsqueda esperó a la publicación. |
| Búsqueda ya había recibido la entrega | Continuó la integración sin reiniciarla. |

En la simulación por turnos, un aviso adelantó el descubrimiento tanto desde el ítem como desde una pizarra. No cambió la prueba de aceptación: al llamar al evaluador `r2`, el buscador debía excluir el plan sin tripulación y conservar el que tenía un sobrecoste de 30, con esa penalización. El control con `r1` descartó también este último y falló. El ítem conserva el reparto de trabajo y el cierre; el aviso no sustituye la [validación del contrato](../../context/playbooks/11-agent-ready-repository-playbook.md#7-calibrate-validation-without-weakening-acceptance) ni la [evidencia para revisión](../../context/review/06-agent-operability-checklist.md#observability-and-proof-of-work).

## Decisión vigente y decisión aplicable

Dos revisores del mismo modelo recibieron los mismos informes: uno con ADR enlazados por sucesión, el otro con una ficha de ID estable y revisiones anteriores consultables. Descartar el plan costoso era correcto para el consumidor de `r1` y un defecto para el de `r2`, aunque ambos usaran el mismo binario a la misma hora. Sin constancia de la versión negociada, ambos revisores dejaron el dictamen abierto. Un enlace a *la regla vigente* sirve para un alta nueva; para revisar una ejecución sirve la cita fija al ADR o a la revisión de la ficha. Ninguna de las dos citas acredita por sí sola el contrato utilizado. El [playbook 04](../../context/playbooks/04-adr-writing-playbook.md#advice-and-lifecycle) y el [playbook 10 §3](../../context/playbooks/10-cross-context-contract-and-anti-corruption-playbook.md#3-record-the-stable-contract-surface) ya permiten esa distinción.

**Cuándo reabrir P1.** Los ensayos fueron sintéticos, no una prueba de Talwrn en producción ni una medida del tiempo ahorrado. Reconsiderar la frase si en un consumidor real se puede reconstruir un relevo en el que la entrega ya era utilizable y estaba documentada, pero el consumidor duplicó el trabajo o esperó al cierre porque no la encontró. Una espera por una decisión de dominio aún abierta no cuenta.
