## Paso 9: Abre un pull request pequeño

Tu trabajo está en la rama `mi-folio`. Ahora lo propones a `main`. Un PR chico tiene un propósito, commits legibles y una descripción clara. La IA comenta; tú decides.

### :keyboard: Actividad

1. Antes de abrirlo, **lee tu diff completo** y pregúntate: ¿cumple cada regla de R1 a R5?, ¿hay cambios que no pediste?

   ```bash
   git diff main...mi-folio
   ```

2. En GitHub, abre la pestaña **Pull requests** y crea uno de `mi-folio` hacia `main`.
3. Dale un título claro (al menos 10 caracteres), por ejemplo: `Implementa FormatearFolio con reglas R1 a R5`.
4. En la descripción, escribe tres secciones:

   ```
   ## Qué cambia
   ## Por qué
   ## Cómo probarlo
   ```

5. Revisa mis comentarios en este issue. Si algo falla, corrige y haz push o edita el PR.

Reviso el título, la descripción y que `dotnet test` y el verificador completo del taller pasen.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- El PR debe ir de `mi-folio` hacia `main` en tu propio repositorio.
- Las tres secciones deben aparecer en la descripción: «Qué cambia», «Por qué» y «Cómo probarlo».

</details>
