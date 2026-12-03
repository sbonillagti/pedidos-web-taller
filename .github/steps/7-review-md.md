## Paso 7: REVIEW.md, las reglas de revisión

La IA comenta; tú decides. Para que una revisión sea consistente, las reglas se escriben:

- `AGENTS.md`: reglas de **todo** el trabajo.
- `REVIEW.md`: **solo** reglas de revisión.

Una revisión, humana o de IA, se hace contra `REVIEW.md`. Cada hallazgo se decide, con argumento: **aceptar**, **discutir** o **descartar**.

### :keyboard: Actividad

1. Crea `pedidos-web/REVIEW.md`. Escribe **al menos 5 reglas de revisión** como lista. Ideas para empezar, adáptalas con tus palabras:
   - Cada regla del contrato (R1 a R5) tiene su test, y cada test tiene un `Assert`.
   - Un cambio de comportamiento trae su test en el mismo cambio.
   - El pull request tiene un solo propósito y se puede revisar en 5 minutos.
   - No hay secretos ni archivos `.env`.
   - Los montos usan `decimal`, nunca `double` ni `float`.
2. Agrega cómo se decide cada hallazgo: debe quedar escrito que se **acepta**, se **discute** o se **descarta**, siempre con argumento.
3. Exige tests: `REVIEW.md` debe mencionar los **tests** como condición de un buen cambio.
4. **No copies las reglas de `AGENTS.md`.** `REVIEW.md` no lleva la sección «Reglas del equipo»: solo reglas de revisión.
5. Haz commit y push a `mi-folio`.

Reviso que exista `REVIEW.md`, que tenga al menos 5 reglas, que mencione aceptar, discutir y descartar, que hable de tests y que no repita el título «Reglas del equipo».

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Cada regla debe ir en una línea que empiece con `-`, `*` o con un número y un punto.
- Piensa qué mirarías tú al revisar el diff de un compañero.

</details>
