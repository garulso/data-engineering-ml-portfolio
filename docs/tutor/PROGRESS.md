# PROGRESS.md (v1.4, 2026-12-02)

## Última sesión
- Fecha: 2026-12-02 · Módulo: M00 · Fase: C · Sprint: M00.1
- Objetivo: cerrar M00.1 con Docker verificado y commit documental.
- Estado final: Docker Engine 29.10.1 instalado por repositorio apt
  oficial (resolute), service enabled, hello-world ejecutado dos veces
  con éxito. Corrección al tutor registrada: asumí que WSL no tenía
  systemd; en este entorno sí lo tiene.

## Estado
- Puerta actual: M00.2 (no iniciada) · Última superada: M00.1
  (2026-12-02) · CI: no existe · Tests: no existen
- KB pendiente: entradas de M00 sin aprobar; docs/kb/legacy/ contiene
  material de prácticas previas que NO cuenta como KB del plan.
- Defensa: n/a

## Horas
- Práctica: 0 · Puerta: 0 (sesión no contabilizada hasta reporte
  del estudiante)
- Acumuladas vs planificadas: 0/60 (M00) · Desviación: 0%

## Archivos de configuración copiados
- PROMPT_MAESTRO_v2.3.md (pegado por el estudiante, 2026-12-01)
- pyproject.toml (redactado por el tutor; configuración declarativa)
- Makefile (redactado por el tutor; configuración declarativa)
- LICENSE MIT (redactado por el tutor; plantilla estándar)

## Errores recurrentes
- Posible división por 2 en lugar de por n (media y SQL). Por verificar
  en M01/M02.

## Errores del tutor reconocidos y corregidos
- Hito de dic-2027 insuficiente; corregido a junio de 2028.
- Prompt v2.1 no exigía explicar comandos; corregido en v2.2.
- Prompt v2.2 emitido como "final" sin auditar dos exigencias;
  corregido en v2.3.
- M00.1: asumí que el repo no existía. Corregido: auditar el estado
  del repo antes de proponer estructura.
- M00.1: asumí que WSL no tenía systemd. Corregido: verificar el
  modo de arranque de servicios con evidencia antes de proponer
  service vs systemctl.

## Repaso pendiente
Ninguno (sin soluciones de nivel 4).

## Entradas KB pendientes de aprobación
- Ninguna del plan. docs/kb/legacy/ no se audita contra la plantilla
  de 8 secciones: no cuenta como KB de M00.

## Problemas de hoja en blanco ya usados
Ninguno.

## Temas [PROFUNDIZAR] añadidos a la KB
Ninguno aprobado aún. Los 5 de M00 siguen en el syllabus; sus
fuentes siguen [NO VERIFICADO] salvo indicación contraria.

## [NO VERIFICADO] pendientes
- Tendencias de mercado de la malla.
- Renderizado de tildes (~~~) en VS Code y flujo de impresión a PDF.
- Fuentes [PROFUNDIZAR] del syllabus M00.
- Versión de PyTorch con soporte sm_120 (se verifica en M00.3).
- Método de instalación de gitleaks (se verifica en M00.4).

## Próxima sesión
Enmendar PROMPT_MAESTRO_v2.3.md sección 14 (docs/kb/legacy/) y
arrancar M00.2: ramas, merge, conflicto provocado, PR,
Conventional Commits.