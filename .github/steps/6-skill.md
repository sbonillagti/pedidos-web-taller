## Paso 6: Una skill, un procedimiento reutilizable

Una **skill** es un procedimiento que Claude Code puede repetir siempre igual. Vive en `.claude/skills/<nombre>/SKILL.md`, con un encabezado (`name` y `description`) y un cuerpo con los pasos.

Se carga por **divulgación progresiva**: Claude Code solo lee la `description` al empezar, y el cuerpo únicamente cuando la skill se activa. Por eso la `description` debe decir **cuándo** usarla.

### :keyboard: Actividad

1. Crea `pedidos-web/.claude/skills/documentar-modulo/SKILL.md`. Escríbela tú, con tus palabras. Punto de partida:

   ```markdown
   ---
   name: documentar-modulo
   description: Documenta un módulo de dominio de Pedidos Web a partir de su código y su spec. Úsala cuando pidan documentar o explicar un módulo.
   ---

   # Documentar un módulo

   1. Lee el código del módulo en `src/` y su spec en `docs/specs/`.
   2. Lista la firma pública y cada regla (R1, R2...) con el archivo donde se cumple.
   3. Anota los casos borde y el test que cubre cada uno.
   4. Si una regla no está escrita, pregunta. No la inventes.
   5. Escribe el resultado en `docs/modulos/<modulo>.md`.
   ```

   El `name` debe ser exactamente `documentar-modulo`, la `description` debe explicar cuándo usarla, y el cuerpo debe tener pasos concretos (al menos 12 líneas en total).

2. **Úsala.** En Claude Code, en modo manual, pide: *«Usa la skill documentar-modulo para documentar el módulo de folios»*. Debe crear `pedidos-web/docs/modulos/folios.md`.
3. **Lee lo que generó.** Todo lo generado es una hipótesis: comprueba que mencione `FormatearFolio` y las reglas R1 a R5 y que no invente nada que no esté en la spec.
4. Ejecuta `dotnet test`, haz commit y push a `mi-folio`.

Reviso que exista la skill con su encabezado y sus pasos, que `docs/modulos/folios.md` documente `FormatearFolio` y la regla R3, y que `dotnet test` siga en verde.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- El archivo debe empezar con `---` en la primera línea y cerrar el encabezado con otro `---`.
- Si Claude Code no activa la skill, revisa que la carpeta se llame igual que el `name` y que la `description` diga cuándo usarla.
- La ruta es `pedidos-web/.claude/skills/documentar-modulo/SKILL.md`, junto al `settings.json` del paso 2.

</details>
