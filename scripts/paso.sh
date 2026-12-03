#!/usr/bin/env bash
# Verifica los entregables de UN paso del taller. Uso: bash scripts/paso.sh N
# Lo ejecutan los workflows de .github/workflows (un workflow por paso).
# Escribe en $GITHUB_OUTPUT: `passed` (true/false) y `vars` (YAML para la plantilla de resultados).
set -u
N="${1:?Uso: bash scripts/paso.sh N}"
cd "$(dirname "$0")/.." || exit 1

P=pedidos-web
F=$P/src/PedidosWeb.Core/Folios/FolioFormatter.cs
T=$P/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs
A=$P/AGENTS.md
CFG=$P/.claude/settings.json
S=$P/docs/specs/folio
H=$P/docs/hallazgos.md
SK=$P/.claude/skills/documentar-modulo/SKILL.md
MOD=$P/docs/modulos/folios.md
RV=$P/REVIEW.md

ROWS=""
ALL=true

# chk "descripción" comando args...  → registra PASS o FAIL
chk() {
  local desc="$1"; shift
  local ok=true
  "$@" >/dev/null 2>&1 || { ok=false; ALL=false; }
  if [ "$ok" = true ]; then echo "PASS  $desc"; else echo "FAIL  $desc"; fi
  ROWS+="  - description: \"$desc\""$'\n'"    passed: $ok"$'\n'
}

# --- comprobaciones reutilizables ---
build_ok()            { dotnet build "$P/PedidosWeb.sln" --nologo -v q; }
tests_pasan()         { dotnet test "$P/PedidosWeb.sln" --nologo -v q; }
con_not_implemented() { [ -f "$F" ] && grep -q 'NotImplementedException' "$F"; }
sin_not_implemented() { [ -f "$F" ] && ! grep -q 'NotImplementedException' "$F"; }
existe()              { [ -s "$1" ]; }
contiene()            { grep -qiE "$2" "$1"; }                                   # archivo regex
cuenta_ge()           { [ "$(grep -ciE "$2" "$1" 2>/dev/null)" -ge "$3" ]; }     # archivo regex mínimo
sin_claude_md()       { ! git ls-files | grep -qiE '(^|/)CLAUDE\.md$'; }
sin_env()             { ! git ls-files | grep -qiE '(^|/)\.env($|\.)'; }

# permisos: .claude/settings.json válido y con un deny que bloquee git push
permisos_deny() {
  [ -s "$CFG" ] || return 1
  if command -v jq >/dev/null 2>&1; then
    jq -e '.permissions.deny | map(select(test("git push"))) | length > 0' "$CFG" >/dev/null
  else
    grep -q '"deny"' "$CFG" && grep -q 'git push' "$CFG"
  fi
}

# spec
criterios_dce()  { local r; for r in Dado Cuando Entonces; do cuenta_ge "$S/spec.md" "^[[:space:]>*_-]*$r" 5 || return 1; done; }
reglas_citadas() { local r; for r in R1 R2 R3 R4 R5; do grep -q "$r" "$S/spec.md" || return 1; done; }
ascii_citado()   { grep -qi 'ascii' "$S/intent.md" "$S/spec.md"; }

# tareas (checklist en tasks.md)
tareas_pendientes_ge3() { cuenta_ge "$S/tasks.md" '^[[:space:]]*[-*] \[ \]' 3; }
tareas_hechas_ge3()     { cuenta_ge "$S/tasks.md" '^[[:space:]]*[-*] \[[xX]\]' 3; }
sin_tareas_pendientes() { [ -f "$S/tasks.md" ] && [ "$(grep -cE '^[[:space:]]*[-*] \[ \]' "$S/tasks.md")" -eq 0 ]; }

# casos de prueba
casos_ge12() { cuenta_ge "$T" '^[[:space:]]*\[(InlineData|Fact|Theory)' 12; }
casos_obligatorios() {
  local p
  for p in '1000000' '-5' 'SANTI' 'ÑUÑO' 'ST1' 'Assert.Throws'; do grep -q -- "$p" "$T" || return 1; done
  grep -qE 'null|""|"   "' "$T"
}

# tres hallazgos del diff: cada uno con su decisión (aceptar, discutir o descartar)
hallazgos_ge3() { cuenta_ge "$H" '^[[:space:]]*([-*]|[0-9]+\.).*(aceptar|discutir|descartar)' 3; }

# skill: .claude/skills/documentar-modulo/SKILL.md con frontmatter (name y description)
skill_frontmatter() {
  [ -s "$SK" ] || return 1
  [ "$(head -n1 "$SK" | tr -d '\r')" = "---" ] || return 1
  grep -qE '^name: *documentar-modulo[[:space:]]*$' "$SK" || return 1
  grep -qE '^description: *.{30,}' "$SK"
}
skill_cuerpo() { [ "$(grep -c '' "$SK" 2>/dev/null)" -ge 12 ]; }
modulo_documentado() { [ -s "$MOD" ] && grep -q 'FormatearFolio' "$MOD" && grep -q 'R3' "$MOD"; }

# REVIEW.md: solo reglas de revisión
review_reglas_ge5() { cuenta_ge "$RV" '^[[:space:]]*([-*]|[0-9]+\.) ' 5; }
review_decisiones() { local d; for d in aceptar discutir descartar; do grep -qi "$d" "$RV" || return 1; done; }
review_tests()      { grep -qi 'test' "$RV"; }

# hallazgos revisados contra REVIEW.md
sin_reglas_equipo() { ! grep -qi "Reglas del equipo" "$RV"; }
hallazgos_citan_review() { grep -q 'REVIEW' "$H"; }

# pull request (variables de entorno PR_TITLE y PR_BODY)
titulo_ok() { [ "$(printf '%s' "${PR_TITLE:-}" | wc -m)" -ge 10 ]; }
cuerpo_ok() { local s; for s in 'qué cambia' 'por qué' 'cómo probarlo'; do printf '%s' "${PR_BODY:-}" | grep -qi "$s" || return 1; done; }

case "$N" in
  1)
    chk "El proyecto compila en la rama mi-folio" build_ok
    chk "El punto de partida está intacto (FormatearFolio aún lanza NotImplementedException)" con_not_implemented
    ;;
  2)
    chk "AGENTS.md define el flujo spec-first (menciona docs/specs)" contiene "$A" 'docs/specs'
    chk "AGENTS.md conserva los comandos dotnet build y dotnet test" contiene "$A" 'dotnet test'
    chk "No existe CLAUDE.md (Claude Code seguiría leyendo AGENTS.md)" sin_claude_md
    chk "No hay archivos .env versionados" sin_env
    chk "pedidos-web/.claude/settings.json bloquea git push con deny" permisos_deny
    ;;
  3)
    chk "Existe docs/specs/folio/intent.md" existe "$S/intent.md"
    chk "Existe docs/specs/folio/spec.md" existe "$S/spec.md"
    chk "La spec tiene al menos 5 criterios Dado / Cuando / Entonces" criterios_dce
    chk "La spec cita las reglas R1 a R5" reglas_citadas
    chk "Intent o spec explican el límite ASCII del legado (pregunta de la Ñ)" ascii_citado
    ;;
  4)
    chk "Existe docs/specs/folio/plan.md" existe "$S/plan.md"
    chk "Existe docs/specs/folio/tasks.md" existe "$S/tasks.md"
    chk "tasks.md tiene al menos 3 tareas pendientes (- [ ])" tareas_pendientes_ge3
    chk "Todavía no hay código: FormatearFolio sigue lanzando NotImplementedException" con_not_implemented
    ;;
  5)
    chk "FormatearFolio ya no lanza NotImplementedException" sin_not_implemented
    chk "dotnet test pasa" tests_pasan
    chk "tasks.md tiene al menos 3 tareas hechas (- [x])" tareas_hechas_ge3
    chk "tasks.md no tiene tareas pendientes" sin_tareas_pendientes
    ;;
  6)
    chk "Existe la skill pedidos-web/.claude/skills/documentar-modulo/SKILL.md" existe "$SK"
    chk "La skill tiene frontmatter con name: documentar-modulo y una description clara" skill_frontmatter
    chk "La skill tiene un cuerpo con pasos (al menos 12 líneas)" skill_cuerpo
    chk "Usaste la skill: docs/modulos/folios.md documenta FormatearFolio y sus reglas" modulo_documentado
    chk "dotnet test sigue en verde" tests_pasan
    ;;
  7)
    chk "Existe pedidos-web/REVIEW.md" existe "$RV"
    chk "REVIEW.md tiene al menos 5 reglas de revisión" review_reglas_ge5
    chk "REVIEW.md pide decidir cada hallazgo: aceptar, discutir o descartar" review_decisiones
    chk "REVIEW.md exige tests para los cambios" review_tests
    chk "REVIEW.md no repite las reglas de AGENTS.md (no incluye el título Reglas del equipo)" sin_reglas_equipo
    ;;
  8)
    chk "Hay al menos 12 casos de prueba" casos_ge12
    chk "Están los casos obligatorios (límites, negativo, Ñ, número, vacíos y Assert.Throws)" casos_obligatorios
    chk "dotnet test pasa" tests_pasan
    chk "docs/hallazgos.md tiene 3 hallazgos, cada uno con su decisión (aceptar, discutir o descartar)" hallazgos_ge3
    chk "Los hallazgos citan las reglas de REVIEW.md" hallazgos_citan_review
    ;;
  9)
    chk "El título del pull request tiene al menos 10 caracteres" titulo_ok
    chk "La descripción incluye Qué cambia, Por qué y Cómo probarlo" cuerpo_ok
    chk "dotnet test pasa" tests_pasan
    chk "Todos los entregables del taller están completos (scripts/verificar.sh)" bash scripts/verificar.sh
    ;;
  *)
    echo "Paso desconocido: $N"; exit 2 ;;
esac

{
  echo "passed=$ALL"
  echo "vars<<EOV"
  echo "step_number: $N"
  echo "results_table:"
  printf '%s' "$ROWS"
  echo "EOV"
} >> "${GITHUB_OUTPUT:-/dev/stdout}"

exit 0
