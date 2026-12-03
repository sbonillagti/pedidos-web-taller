# Módulo 02 · Mi mapa del SDLC

> **Módulo opcional.** Ya no forma parte del recorrido automático del taller. Úsalo como actividad extra después del paso 8.

Esta página es la **guía** para llenar `pedidos-web/docs/mapa-sdlc.md`. El mapa es el artefacto que el equipo revisa para saber qué confiar de la IA y qué vigilar.

## Qué entregas

1. `pedidos-web/docs/mapa-sdlc.md`, creado desde [`pedidos-web/docs/plantilla-mapa-sdlc.md`](../pedidos-web/docs/plantilla-mapa-sdlc.md).
2. La evidencia de las rondas A y B: tiempo, errores y correcciones, en las columnas **Sin IA** y **Con Claude Code**.

Modelo de referencia: el caso de Valentina y TurnoVet en [`caso-scrum-y-sdd.pdf`](caso-scrum-y-sdd.pdf).

## Cómo llenar la tabla

Para cada etapa (requisitos, diseño, código, pruebas, revisión y despliegue, mejora continua):

- **Se delega a Claude:** la tarea concreta, no «Claude escribe el código».
- **Artefacto versionado:** qué queda en el repo (`intent.md`, `spec.md`, `plan.md`, `tasks.md`, tests, PR, documentación).
- **Revisa una persona:** quién y qué revisa.
- **Riesgo:** qué puede salir mal.
- **Evento Scrum:** planificación, daily, revisión o retrospectiva.

Pista: «Código: Claude implementa `FormatearFolio()` según el plan aprobado. Revisa una persona el diff contra la tabla de reglas R1 a R5» es específico. «Código: Claude escribe el código» no sirve.

## Verificación

Nada. Este módulo es opcional y no tiene verificación automática.

## Antes de dar por terminado

Revisa el diff antes de hacer commit: ¿cumple cada regla de R1 a R5?, ¿hay cambios que no pediste? Después haz el commit y el push tú.
