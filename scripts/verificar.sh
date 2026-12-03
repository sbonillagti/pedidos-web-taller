#!/usr/bin/env bash
# Verifica todos los entregables del taller (Definition of Done). Se ejecuta desde la raíz del repo.
# Los workflows por paso usan scripts/paso.sh; este script resume el estado completo.
set -u
cd pedidos-web || { echo "❌ No existe la carpeta pedidos-web"; exit 1; }
FAIL=0
ok()  { echo "✅ $1"; }
bad() { echo "❌ $1"; FAIL=1; }

F=src/PedidosWeb.Core/Folios/FolioFormatter.cs
T=tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs
S=docs/specs/folio

# Entorno
if grep -qi 'docs/specs' AGENTS.md; then ok "AGENTS.md define el flujo spec-first"; else bad "AGENTS.md no menciona docs/specs"; fi
if [ -s .claude/settings.json ] && grep -q 'git push' .claude/settings.json; then ok "settings.json bloquea git push"; else bad "falta .claude/settings.json con un deny de git push"; fi

# Spec, plan y tareas
for A in intent.md spec.md plan.md tasks.md; do
  if [ -s "$S/$A" ]; then ok "docs/specs/folio/$A existe"; else bad "falta docs/specs/folio/$A"; fi
done
if [ -f "$S/spec.md" ] && [ "$(grep -cE 'Dado|Cuando|Entonces' "$S/spec.md")" -ge 15 ]; then ok "spec con criterios Dado/Cuando/Entonces"; else bad "spec con menos de 15 líneas Dado/Cuando/Entonces"; fi
if [ -f "$S/tasks.md" ] && [ "$(grep -cE '^[[:space:]]*[-*] \[ \]' "$S/tasks.md")" -eq 0 ] && [ "$(grep -cE '^[[:space:]]*[-*] \[[xX]\]' "$S/tasks.md")" -ge 3 ]; then ok "todas las tareas están hechas"; else bad "tasks.md tiene tareas pendientes o menos de 3 tareas"; fi

# Implementación
if [ -f "$F" ] && ! grep -q 'NotImplementedException' "$F"; then ok "FormatearFolio implementado"; else bad "FormatearFolio todavía lanza NotImplementedException"; fi

# Casos de prueba
N=$(grep -cE '^\s*\[(InlineData|Fact|Theory)' "$T" 2>/dev/null)
if [ "${N:-0}" -ge 12 ]; then ok "casos de prueba: $N (mínimo 12)"; else bad "casos de prueba: ${N:-0} (mínimo 12)"; fi
miss=""
grep -q '1000000' "$T" || miss="$miss límite 1000000;"
grep -q -- '-5' "$T" || miss="$miss número negativo -5;"
grep -q 'SANTI' "$T" || miss="$miss sucursal de 5 letras SANTI;"
grep -q 'ÑUÑO' "$T" || miss="$miss sucursal con Ñ;"
grep -q 'ST1' "$T" || miss="$miss sucursal con número ST1;"
grep -qE 'null|""|"   "' "$T" || miss="$miss sucursal vacía o null;"
grep -q 'Assert.Throws' "$T" || miss="$miss pruebas de excepciones (Assert.Throws);"
if [ -z "$miss" ]; then ok "casos obligatorios presentes"; else bad "faltan casos:$miss"; fi

# Skill y REVIEW.md
SK=.claude/skills/documentar-modulo/SKILL.md
if [ -s "$SK" ] && grep -qE '^name: *documentar-modulo' "$SK" && grep -qE '^description: *.{30,}' "$SK"; then ok "skill documentar-modulo con frontmatter"; else bad "falta la skill documentar-modulo con name y description"; fi
if [ -s docs/modulos/folios.md ] && grep -q 'FormatearFolio' docs/modulos/folios.md; then ok "módulo de folios documentado con la skill"; else bad "falta docs/modulos/folios.md"; fi
if [ -s REVIEW.md ] && [ "$(grep -cE '^[[:space:]]*([-*]|[0-9]+\.) ' REVIEW.md)" -ge 5 ]; then ok "REVIEW.md con al menos 5 reglas"; else bad "REVIEW.md necesita al menos 5 reglas de revisión"; fi

# Hallazgos del diff
if [ -f docs/hallazgos.md ] && [ "$(grep -ciE '^[[:space:]]*([-*]|[0-9]+\.).*(aceptar|discutir|descartar)' docs/hallazgos.md)" -ge 3 ] && grep -q 'REVIEW' docs/hallazgos.md; then ok "3 hallazgos con decisión, según REVIEW.md"; else bad "docs/hallazgos.md necesita 3 hallazgos con su decisión y citar REVIEW.md"; fi

echo
if [ $FAIL -eq 0 ]; then echo "Taller completo 🎉"; else echo "Quedan entregables pendientes."; fi
exit $FAIL
