# PROGRESS.md (v1.3, 2026-12-01)

## Última sesión
- Fecha: 2026-12-01 · Módulo: M00 · Fase: C (iniciada) · Sprint: M00.1
- Objetivo: cerrar M00.1 con entorno verificado, repo congelado y primer
  push.
- Estado final: M00.1 cerrada con evidencia. Ubuntu 26.04.1 verificado,
  uv 0.13.12, Git 2.53.0, Python 3.13.18 vía uv, .venv creado, uv.lock
  generado, repo sincronizado con origin/main (commit e568ad0).

## Estado
- Puerta actual: M00.2 (no iniciada) · Última superada: M00.1
  (2026-12-01) · CI: no existe · Tests: no existen
- KB pendiente: entradas de M00 sin aprobar
- Defensa: n/a

## Horas
- Práctica: 0 · Puerta: 0 (la sesión no se contabiliza hasta reporte
  del estudiante)
- Acumuladas vs planificadas: 0/60 (M00) · Desviación: 0%

## Archivos de configuración copiados
- PROMPT_MAESTRO_v2.3.md (pegado por el estudiante, 2026-12-01)
- pyproject.toml (redactado por el tutor; configuración declarativa,
  no lógica; registrado por R3)
- Makefile (redactado por el tutor; configuración declarativa;
  registrado por R3)
- LICENSE MIT (redactado por el tutor; plantilla estándar)

## Errores recurrentes
- Posible división por 2 en lugar de por n (media y SQL). Por verificar
  en M02/M01.

## Errores del tutor reconocidos y corregidos
- Se afirmó que el hito de dic-2027 se validaba al cerrar M2; corregido
  a junio de 2028.
- El prompt v2.1 no exigía explicar qué hace cada comando; corregido en
  v2.2 con ficha de comando y R18.
- El prompt v2.2 se emitió como "final" sin auditar dos exigencias del
  estudiante; corregido en v2.3 (R18, R19, secciones 9 y 11). Regla
  nueva: auditar cada exigencia con regla operativa antes de declarar
  "final" un prompt.
- M00.1: el tutor asumió que el repo no existía y propuso crearlo desde
  cero. El estudiante corrigió: el repo ya existía y estaba conectado a
  GitHub. Corregido: se auditó el estado real antes de tocar nada.
  Regla nueva: al inicio de un módulo, auditar el estado del repo con
  `git status`, `git log --oneline -5`, `git remote -v` y `find` antes
  de proponer creación de estructura.

## Repaso pendiente
Ninguno (sin soluciones de nivel 4).

## Entradas KB pendientes de aprobación
- docs/kb/00-wsl2-ubuntu-data-science.md (existente, sin auditar contra
  la plantilla de 8 secciones)
- docs/kb/01-sistema-archivos-linux.md (existente, sin auditar)
- docs/kb/02-git-basico.md (existente, sin auditar)

## Problemas de hoja en blanco ya usados
Ninguno.

## Temas [PROFUNDIZAR] añadidos a la KB
Ninguno aprobado aún. Los 5 de M00 están listados en el syllabus; sus
fuentes siguen [NO VERIFICADO] salvo que se indique lo contrario.

## [NO VERIFICADO] pendientes
- Tendencias de mercado de la malla (sección 13).
- Renderizado de tildes (~~~) en VS Code y flujo de impresión a PDF.
- Fuentes [PROFUNDIZAR] del syllabus M00.
- Las versiones de Ubuntu, uv y Git ya están verificadas por evidencia
  del estudiante (2026-12-01).

## Próxima sesión
M00.2: ramas, merge, conflicto provocado, PR, Conventional Commits.
Primera acción: diagnóstico breve de Git remoto y ramas.