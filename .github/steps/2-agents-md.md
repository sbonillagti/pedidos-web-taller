## Paso 2: AGENTS.md y permisos, las reglas se ejecutan

`AGENTS.md` es la memoria del proyecto: comandos, convenciones y reglas SDD. Es el estándar abierto que leen los agentes. Pero una regla escrita no es un control: lo crítico se bloquea con permisos.

### Trampa frecuente

**No ejecutes `/init`.** Crea `CLAUDE.md` y Claude Code deja de leer `AGENTS.md`. Si existe `CLAUDE.md`, `AGENTS.md` pasa a ser solo un respaldo.

### :keyboard: Actividad

1. Lee `pedidos-web/AGENTS.md` completo. Ya trae los comandos y las reglas del equipo, entre ellas «nada de commit, push ni merge». No debe contener secretos.
2. Pregunta a Claude Code, en plan mode: *«¿Cuáles son las reglas de este proyecto?»*. La respuesta debe citar `AGENTS.md`.
3. **Edítalo tú, a mano.** Agrega una sección «Flujo spec-first» que diga, con tus palabras:
   - Las specs viven en `pedidos-web/docs/specs/folio/`.
   - El orden es `intent.md` → `spec.md` → `plan.md` → `tasks.md`.
   - Sin spec aprobada no hay código. Sin leer el diff no hay commit.
   - Cada tarea es un paso chico de unas ~80 líneas.
4. **Haz que la regla se cumpla sola.** Crea `pedidos-web/.claude/settings.json` con un `deny` para que Claude Code no pueda hacer `git push` ni `git commit`:

   ```json
   {
     "permissions": {
       "deny": [
         "Bash(git push *)",
         "Bash(git commit *)"
       ]
     }
   }
   ```

   Los permisos se evalúan en orden `deny`, `ask`, `allow`, y un `deny` no se salta con un `allow`.
5. Haz commit y push **a la rama `mi-folio`** (el commit lo haces tú):

   ```bash
   git add pedidos-web/AGENTS.md pedidos-web/.claude/settings.json
   git commit -m "docs: flujo spec-first y permisos"
   git push
   ```

Reviso que `AGENTS.md` mencione `docs/specs` y conserve los comandos de `dotnet`, que no exista `CLAUDE.md` ni archivos `.env`, y que `settings.json` bloquee `git push`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si ejecutaste `/init`, borra el `CLAUDE.md` que creó y vuelve a hacer push.
- El `settings.json` debe ser JSON válido y estar en `pedidos-web/.claude/`.
- La ruta `docs/specs` debe aparecer escrita en `AGENTS.md`.

</details>
