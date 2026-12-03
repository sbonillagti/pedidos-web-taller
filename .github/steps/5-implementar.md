## Paso 5: Implementa en pasos chicos

Ejecuta `tasks.md` tarea por tarea con Claude Code. Cada tarea sigue el ciclo de la capacitación:

1. Tests en verde antes de empezar.
2. Cambio chico, unas ~80 líneas.
3. Correr los tests.
4. Commit. Si falla, vuelve atrás.

### :keyboard: Actividad

1. Cambia a modo manual con `Shift+Tab` para que Claude Code pida permiso antes de cada archivo. Con tu `deny` del paso 2, no podrá hacer `git push` ni `git commit`: los haces tú.
2. Para cada tarea de `tasks.md`:
   - Pídele que haga **solo** esa tarea.
   - Lee el diff completo.
   - Ejecuta `dotnet test`.
   - Pregúntale: *«¿Por qué elegiste esto?»*. Si no te convence, rechaza el cambio.
   - Marca la tarea como hecha en `tasks.md` (`- [x]`) y haz commit tú.
3. Cuando termines todas, haz push a `mi-folio`.

### Refactorizar no es corregir

Refactorizar cambia la forma, no el comportamiento: renombrar, extraer un método, quitar duplicados. Corregir un bug o agregar una validación cambia el comportamiento y necesita su test. Ante un bug: primero el test en rojo, luego el cambio mínimo.

Reviso que `FormatearFolio` esté implementada, que `dotnet test` pase y que todas las tareas estén marcadas (`- [x]`, ninguna `- [ ]`).

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si Claude Code hace más de lo que pediste, rechaza el cambio y repite la instrucción acotada.
- Si los tests fallan después de un cambio, vuelve atrás con `git restore pedidos-web/src` y pide la tarea otra vez con el error.

</details>
