## Paso 4: Plan y tareas, en plan mode

Antes de que Claude Code escriba código, planificas con él. El plan se hace en **plan mode, sin tocar archivos**.

```
plan.md   → Cómo. Se hace en plan mode, sin tocar archivos.
tasks.md  → Pasos chicos y revisables (unas ~80 líneas cada uno).
```

### :keyboard: Actividad

1. Abre Claude Code en plan mode:

   ```bash
   claude --permission-mode plan
   ```

2. Pídele un plan para implementar la spec de `pedidos-web/docs/specs/folio/spec.md`. Pídele que cite `AGENTS.md` y que **no edite archivos**.
3. **Lee el plan.** Si aparece algo que no está en la spec, por ejemplo un formato distinto o una regla inventada, dile que se detenga y pregunte.
4. Guarda el plan aprobado en `pedidos-web/docs/specs/folio/plan.md`.
5. Pídele que lo divida en `pedidos-web/docs/specs/folio/tasks.md` como **checklist**, con al menos 3 tareas:

   ```
   - [ ] Tarea 1: qué cambia y en qué archivo. Test que la verifica.
   - [ ] Tarea 2: ...
   ```

6. Aprueba `tasks.md` antes de editar nada. Haz commit y push a `mi-folio`.

> Regla: si no puedes revisar una tarea en 5 minutos, es demasiado grande.

Reviso que existan `plan.md` y `tasks.md` con al menos 3 tareas pendientes (`- [ ]`) y que todavía **no** haya código: `FormatearFolio` debe seguir lanzando `NotImplementedException`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si el plan propone algo que no está en la spec, vuelve al paso 3 y corrige la spec, o descarta la idea.
- Si ya empezaste a implementar, restaura `pedidos-web/src` desde `main` antes de hacer push.

</details>
