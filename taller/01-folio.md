# Módulo 01 · La regla del folio

Esta página es la **referencia** del contrato de `FormatearFolio()`. El recorrido paso a paso está en [`.github/steps/`](../.github/steps/): los pasos 3, 5 y 8 de la Unidad 1 usan este contenido.

## Por qué importa

Cada pedido tiene un **folio**: el código que aparece en la factura, en el correo al cliente y en las búsquedas del portal. El sistema legado lo arma con el código de la sucursal y el número correlativo. El portal nuevo debe generarlo **exactamente igual**; si no coincide, el cliente no encuentra sus pedidos antiguos.

## Contrato

- **Archivo:** `pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs`
- **Firma:** `public static string FormatearFolio(int numero, string sucursal)`
- **Salida:** `PED-{SUCURSAL}-{NUMERO}`, por ejemplo `PED-STGO-000123`.

## Reglas

| # | Regla | Si no se cumple |
|---|---|---|
| R1 | `numero` va de 1 a 999999, ambos incluidos | `ArgumentOutOfRangeException` |
| R2 | `sucursal` pierde espacios al inicio y al final, y pasa a mayúsculas | (transformación, no error) |
| R3 | Después de R2, `sucursal` tiene entre 2 y 4 letras de la A a la Z. Sin Ñ, tildes, números ni espacios internos. Si es `null` o vacía, también falla | `ArgumentException` |
| R4 | `numero` se completa con ceros a la izquierda hasta 6 dígitos | (formato) |
| R5 | Si `numero` y `sucursal` son inválidos a la vez, se valida primero `numero` | define cuál excepción sale |

**Pregunta de comprensión (paso 3):** ¿por qué R3 no acepta la Ñ? Pista: el legado guarda el código en un campo ASCII de 4 caracteres.

## Ejemplos

| `numero` | `sucursal` | Resultado |
|---|---|---|
| `123` | `"STGO"` | `"PED-STGO-000123"` |
| `1` | `"VAL"` | `"PED-VAL-000001"` |
| `999999` | `"CO"` | `"PED-CO-999999"` |
| `45` | `" stgo "` | `"PED-STGO-000045"` |
| `0` | `"STGO"` | `ArgumentOutOfRangeException` |
| `1000000` | `"STGO"` | `ArgumentOutOfRangeException` |
| `-5` | `"VAL"` | `ArgumentOutOfRangeException` |
| `7` | `""`, `"   "` o `null` | `ArgumentException` |
| `7` | `"S"` | `ArgumentException` (1 letra) |
| `7` | `"SANTI"` | `ArgumentException` (5 letras) |
| `7` | `"ÑUÑO"` | `ArgumentException` (la Ñ no es A–Z) |
| `7` | `"ST1"` | `ArgumentException` (tiene un número) |
| `0` | `"S"` | `ArgumentOutOfRangeException` (R5) |

## Estado inicial

`FolioFormatterTests.cs` trae **3 tests** con los casos base (las tres primeras filas de la tabla). Los demás casos no tienen test: los agregas en el paso 8.

## Casos obligatorios (paso 8)

| Caso | Regla |
|---|---|
| `numero` = `0` y `1000000` | R1: límites |
| `numero` = `-5` | R1: negativo |
| `sucursal` = `" stgo "` → `PED-STGO-...` | R2 |
| `sucursal` = `"S"` y `"SANTI"` | R3: longitud |
| `sucursal` = `"ÑUÑO"` y `"ST1"` | R3: Ñ y números |
| `sucursal` = `null`, `""` o `"   "` | R3: vacías |
| `numero` = `0` con `sucursal` = `"S"` | R5 |

Requisitos: al menos 12 casos entre `[Fact]` e `[InlineData]`, un test por regla y un `Assert` en cada test.

## Errores comunes

- **Olvidar el `Trim()` antes de validar.** Si validas antes de quitar espacios, `" stgo "` falla.
- **Validar `null` después de `ToUpper()`.** Revisa `null` antes.
- **Usar `ToString("D6")` sin probar el límite.** `1000000` tiene 7 dígitos: R1 lo rechaza antes de formatear.
- **Aceptar la Ñ con una regex que ignora la cultura.** Usa rangos explícitos `A` a `Z`.
- **Usar `double` o `float`.** El dinero va en `decimal`, según `AGENTS.md`.
