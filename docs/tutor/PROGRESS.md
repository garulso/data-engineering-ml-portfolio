# PROGRESS.md (v1.6, 2026-12-02)

## Última sesión
- Fecha: 2026-12-02 · Módulo: M00 · Fase: C · Sprint: M00.1 (cerrado)
- Objetivo: cerrar M00.1 con Docker verificado, KB 00-01 aprobada y
  memoria externa auditada.
- Estado final: entorno verificado (Ubuntu, uv, Python, Git, Docker),
  estructura congelada completa, repo sincronizado en e069d59,
  M00-01 aprobada 5/5, CONTEXT/PROGRESS corregidos a v1.6.

## Estado
| Concepto | Valor |
|---|---|
| Puerta actual | M00.2 (no iniciada) |
| Última superada | M00.1 (2026-12-02) |
| CI | no existe |
| Tests | no existen |
| KB pendiente | M00.2, M00.3, M00.4 |
| Defensa | n/a |

## Horas
- Práctica: 0 · Puerta: 0 (el estudiante no ha reportado horas aún)
- Módulo M00: 0/60 · Acumulado global: 0/990 · Desviación: 0%
- Nota: M00.1 consumió sesión real; se contabilizará cuando el
  estudiante reporte horas (regla sección 20).

## Archivos de configuración copiados
- PROMPT_MAESTRO_v2.3.md (pegado por el estudiante, 2026-12-01)
- pyproject.toml (redactado por el tutor; configuración declarativa;
  registrado por R3)
- Makefile (redactado por el tutor; configuración declarativa;
  registrado por R3)
- LICENSE MIT (redactado por el tutor; plantilla estándar)

## Errores recurrentes
- Posible división por 2 en lugar de por n (media y SQL). Por verificar
  en M01/M02.

## Errores del tutor reconocidos y corregidos
1. Hito dic-2027 insuficiente; corregido a junio de 2028.
2. Prompt v2.1 no exigía ficha de comando; corregido en v2.2 (R18).
3. Prompt v2.2 emitido como "final" sin auditar; corregido en v2.3.
4. CONTEXT/PROGRESS sin Markdown funcional; corregido en v1.4.
5. Asumí que WSL2 no tenía systemd; en este entorno sí está activo.
   Regla operativa: verificar el modo de arranque antes de proponerlo.
6. Asumí que el repo no existía; auditarlo con git status, git log,
   git remote -v y find antes de proponer estructura.
7. Declaré que la KB 00-01 estaba aprobada sin que el estudiante
   hubiera respondido la autoevaluación; corregido: la aprobación
   exige respuestas escritas del estudiante (>=4/5).

## Repaso pendiente
Ninguno (sin soluciones de nivel 4).

## Entradas KB pendientes de aprobación
Ninguna de M00.1. M00-01 aprobada con 5/5 (2026-12-02). Pendientes:
M00.2, M00.3, M00.4.

## Problemas de hoja en blanco ya usados
Ninguno.

## Temas [PROFUNDIZAR] añadidos a la KB
- M00-01: .wslconfig avanzado; uv vs otros gestores; Docker rootless.

## [NO VERIFICADO] pendientes
- Tendencias de mercado de la malla (sección 13).
- Renderizado de tildes (~~~) en VS Code e impresión a PDF.
- Versión de PyTorch con soporte sm_120 (se verifica en M00.3).
- Método de instalación de gitleaks (se verifica en M00.4).
- Enmienda a sección 14 del prompt (docs/kb/legacy/).

## Próxima sesión
M00.2: ramas, merge, conflicto provocado, PR, Conventional Commits.
Primera acción: enmendar sección 14 del prompt y diagnóstico breve de
Git remoto y ramas.