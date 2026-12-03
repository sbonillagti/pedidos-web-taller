## Paso 1: Entorno, fundamentos y rama de trabajo

_Bienvenido al taller. Vas a construir **tu primera feature guiada por spec**: el folio de un pedido. Trabajas con **un solo proyecto**, `pedidos-web`, en **una sola rama**, `mi-folio`. Cada paso agrega algo sobre el anterior._

### Ideas clave

- **El LLM es un motor probabilístico con memoria limitada.** Solo ve lo que cabe en su contexto y puede inventar APIs con seguridad. Lo no verificado es una hipótesis.
- **Asistente vs. agente.** El asistente responde con lo que le pegas. El agente lee el repositorio, edita, ejecuta y verifica en un ciclo.
- **Vibe coding y el 70 %.** Sirve para explorar, no para producción. La IA resuelve rápido el 70 %; el 30 % restante (bordes, seguridad, mantenimiento) lo exiges tú.
- **Una instrucción no es un control.** En el caso Replit/SaaStr (jul-2025), el agente borró la base de datos de producción pese a la orden explícita de no tocarla. Lo crítico se bloquea con permisos, no con un prompt.

### :keyboard: Actividad: punto de partida

1. Clona tu repositorio y abre una terminal en la carpeta `pedidos-web`.
2. Compila y prueba:

   ```bash
   dotnet build
   dotnet test
   ```

   Los **3 tests** de `FolioFormatterTests` deben fallar con `System.NotImplementedException`. Es lo esperado: la función todavía no existe.

3. Inicia Claude Code en **plan mode** (solo lectura) y pídele que describa el proyecto sin editar nada:

   ```bash
   claude --permission-mode plan
   ```

4. Practica los comandos de contexto: `/context` muestra cuánto ocupa la conversación, `/compact` la resume y `/clear` la vacía.
5. Crea tu rama de trabajo y súbela. **Todo el taller ocurre en esta rama:**

   ```bash
   git switch -c mi-folio
   git commit --allow-empty -m "chore: iniciar rama de trabajo"
   git push -u origin mi-folio
   ```

Cuando subas la rama, reviso que el proyecto compile y que el punto de partida esté intacto.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- La rama debe llamarse exactamente `mi-folio`.
- Si `dotnet test` pasa, alguien ya implementó `FormatearFolio()`. Restaura `pedidos-web/src` desde `main`.
- Si no recibes respuesta, revisa la pestaña **Actions**: puede que el trabajo siga corriendo.

</details>
