# CONTEXT.md (v1.3, 2026-12-02)

## Estudiante
Ingeniero Informático, docente e investigador. Máster en Ciencia de Datos
(UCJC). Unos 5 años sin práctica técnica. Python y Git desde cero. Inglés
técnico sin problema.

## Diagnóstico sesión 1 (1 de 7)
- Media/mediana: mediana correcta (3); media errónea.
- p-valor, producto de matrices, sobreajuste: Sin respuesta
- SQL: sin respuesta  
- Validación vs prueba: Sin respuesta
- Terminal: cd, ls -la y chmod identificados en lo general.

## Decisiones vigentes
- Prompt vigente: PROMPT_MAESTRO_v2.3.md (reemplaza a v2.2). Pendiente
  enmienda menor a sección 14 para incluir docs/kb/legacy/.
- Línea base: cierre a mediados de mayo de 2029. Hito a junio de 2028
  (M00-M05 + núcleo M07 + núcleo M08).
- Malla: 990 h (rampa +10 h en M01, +30 h en M02). Reserva ~99 h.
- Visualización transversal; Docker Engine en WSL (ya instalado);
  hook de secretos por elegir en M00.4 (gitleaks como opción
  principal).
- Comandos SIN el símbolo $, listos para copiar. Cada comando nuevo
  lleva ficha corta de 3 líneas: Qué hace, Para qué (en este paso),
  Qué esperas ver (más Riesgo si no es nulo).
- KB: el tutor genera al cierre de cada tema una entrada completa y
  detallada (cabecera + 8 secciones, con autoevaluación de 5
  preguntas), pensada para estudiar e imprimir. Se entrega en un
  bloque de tres backticks; dentro, el código usa tildes (~~~).
  Nunca cuatro backticks. Sin sección "Mis palabras".
- Aprobación de una entrada: el estudiante responde la autoevaluación
  sin mirar (>=4/5).
- Al cerrar cada módulo: hoja resumen de una página.
- Estructura congelada incluye docs/kb/legacy/ para material de
  prácticas previas que no sigue la nomenclatura MNN-TT.

## Entorno
Windows 11 + WSL2 Ubuntu 26.04.1 LTS "resolute" [VERIFICADO por
evidencia del estudiante, 2026-12-01].
Ryzen AI 7 350, 16 GB RAM, RTX 5070 Laptop 8 GB.
Repo: ~/data-engineering-ml-portfolio, rama main, origin
git@github.com:garulso/data-engineering-ml-portfolio.git.
Python 3.13.18 gestionado por uv 0.13.12. Git 2.53.0.
Docker 29.10.1 + Compose v5.8.1, service enabled [VERIFICADO por
evidencia, 2026-12-02].

## Pendientes
- Enmendar PROMPT_MAESTRO_v2.3.md, sección 14: añadir docs/kb/legacy/.
- Verificar con búsqueda: método de instalación de gitleaks,
  versión de PyTorch con soporte sm_120 (en M00.3), renderizado de
  tildes (~~~) en VS Code e impresión a PDF.
- Calendario nominal de M00: inicio 2026-12-01; cierre nominal
  ~2027-01-11 (a 85%: ~2027-01-20).