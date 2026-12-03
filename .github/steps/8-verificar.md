## Paso 8: Verifica antes de aceptar

Antes de aceptar cualquier cambio de IA, haz tres cosas:

1. **Leer** todo el diff.
2. **Ejecutar** los tests y el caso que te preocupa.
3. **Preguntar** «¿por qué elegiste esto?».

> Todo lo generado es una hipótesis hasta que se prueba. Cobertura no es calidad: un test sin `Assert` también cubre la línea.

### :keyboard: Actividad A: casos borde

Los 3 tests base no detectan si falta una regla. Edita `pedidos-web/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs` y agrega, como mínimo:

| Caso | Regla |
|---|---|
| `numero` = `0` y `1000000` | R1: límites |
| `numero` = `-5` | R1: negativo |
| `sucursal` = `" stgo "` → `PED-STGO-...` | R2: espacios y mayúsculas |
| `sucursal` = `"S"` y `"SANTI"` | R3: menos de 2 y más de 4 letras |
| `sucursal` = `"ÑUÑO"` y `"ST1"` | R3: Ñ y números |
| `sucursal` = `null`, `""` o `"   "` | R3: vacías |
| `numero` = `0` con `sucursal` = `"S"` | R5: qué excepción sale primero |

- Usa `[InlineData]` para valores simples y `Assert.Throws<...>` para las excepciones.
- Un test por regla, y cada test con su `Assert`.
- **Al menos 12 casos** entre `[Fact]` e `[InlineData]`. Todos deben pasar.

### :keyboard: Actividad B: tres hallazgos

Lee el diff de tu rama contra `main` (`git diff main...mi-folio`) **aplicando las reglas de tu `REVIEW.md`** y anota **tres hallazgos** en `pedidos-web/docs/hallazgos.md`. Cada hallazgo cita la regla de `REVIEW.md` que aplica y lleva su **decisión**, con argumento:

```
1. Hallazgo: ... (REVIEW.md, regla X). Decisión: aceptar, porque ...
2. Hallazgo: ... (REVIEW.md, regla Y). Decisión: discutir, porque ...
3. Hallazgo: ... (REVIEW.md, regla Z). Decisión: descartar, porque ...
```

Una decisión puede ser **aceptar**, **discutir** o **descartar**. Puede ser un hallazgo tuyo o de Claude Code.

Haz commit y push a `mi-folio`.

Reviso que haya al menos 12 casos, que estén los obligatorios, que `dotnet test` pase y que `hallazgos.md` tenga tres hallazgos con su decisión y cite `REVIEW.md`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si un caso falla, puede ser la implementación o el test. Vuelve a la spec antes de cambiar el test.
- Cada hallazgo debe ir en una línea que empiece con `1.`, `2.`, `3.` o con `-`, incluir la palabra aceptar, discutir o descartar, y el archivo debe nombrar `REVIEW.md`.

</details>
