{%- set all_passed = (results_table | selectattr("passed") | length) == (results_table | length) %}

{%- if all_passed %}

## Paso {{ step_number }} - Aprobado ✅

{%- else %}

## Paso {{ step_number }} - Falta algo ❌

Algunas comprobaciones fallaron. Revisa la tabla, corrige y vuelve a hacer `git push`.
{%- endif %}

| Estado | Comprobación |
| ------ | ------------ |

{%- for row in results_table %}
| {% if row.passed -%}✅ - Cumple{%- else -%}❌ - Falta{%- endif %} | {{ row.description }} |
{%- endfor %}
