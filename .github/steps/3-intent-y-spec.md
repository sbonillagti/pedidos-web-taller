## Paso 3: Primero el qué, luego el cómo (intent y spec)

```
intent.md  →  spec.md  →  plan.md  →  tasks.md
Qué y por qué   Reglas y criterios   Cómo (plan mode)   Pasos chicos
```

**Sin spec aprobada no hay código.**

### Pregunta de comprensión

Antes de escribir, responde:

> ¿Por qué la regla R3 no acepta la `Ñ`, aunque sea una letra del español?

Pista: el sistema legado guarda el código de sucursal en un campo ASCII de 4 caracteres. Tu respuesta va dentro de `intent.md`.

### :keyboard: Actividad: escribe la spec

1. Lee el contrato en `pedidos-web/README.md`, sección «La función del taller», y la referencia `taller/01-folio.md`.
2. Crea `pedidos-web/docs/specs/folio/intent.md` con:
   - **Qué:** generar el folio `PED-{SUCURSAL}-{NUMERO}`.
   - **Por qué:** el cliente debe encontrar sus pedidos antiguos con el mismo código de la factura.
   - **Por qué R3 rechaza la Ñ:** tu respuesta a la pregunta de arriba.
   - **Fuera de alcance:** cualquier otro formato u otra regla.
3. Crea `pedidos-web/docs/specs/folio/spec.md`. Escribe un criterio por cada regla, **empezando por el identificador de la regla** (R1 a R5), en formato Dado / Cuando / Entonces:

   ```
   R1
   Dado un número 0
   Cuando se formatea el folio con sucursal "STGO"
   Entonces se lanza ArgumentOutOfRangeException
   ```

4. Revisa tu spec: ¿alguien puede verificar cada criterio con un test sin preguntarte nada? Si no, reescríbelo.
5. Haz commit y push a `mi-folio`.

> La spec es tuya. Claude Code no la escribe por ti en este paso.

Reviso que existan `intent.md` y `spec.md`, que la spec tenga al menos 5 criterios Dado / Cuando / Entonces, que cite R1 a R5 y que explique el límite ASCII.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Usa la palabra «ASCII» en tu explicación de la Ñ.
- Si una regla no está escrita, pregunta. No la inventes.

</details>
