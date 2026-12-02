# CONTEXT.md (v1.2, 2026-12-01)

## Estudiante
Ingeniero Informático, docente e investigador. Máster en Ciencia de Datos (UCJC). Unos 5 años sin práctica técnica. Python y Git en cero. Inglés técnico sin problema.

## Diagnóstico sesión 1 (1 de 7)
- Media/mediana: mediana correcta (3); media errónea (dio 56, correcta 22,4). Eligió la media como "lo típico" sin justificar.
- p-valor, producto de matrices, sobreajuste: "no sé".
- SQL: `select sum(price)/2, from listings` (no ejecuta; no calcula lo pedido).
- Validación vs prueba: confundió prueba con entrenamiento.
- Terminal: cd, ls -la y chmod identificados en lo general.
- Hipótesis a verificar: posible hábito de dividir por 2 en vez de por n.

## Decisiones vigentes
- Prompt vigente: PROMPT_MAESTRO_v2.3.md (reemplaza a v2.2).
- Línea base: cierre a mediados de mayo de 2029. Hito a junio de 2028 (M00-M05 + núcleo M07 + núcleo M08).
- Malla: 990 h (rampa +10 h en M01, +30 h en M02). Reserva ~99 h.
- Visualización transversal; Docker Engine en WSL; hook de secretos por elegir en M00.4.
- Comandos SIN el símbolo $, listos para copiar. Cada comando nuevo lleva ficha corta de 3 líneas: Qué hace, Para qué (en este paso), Qué esperas ver (más Riesgo si no es nulo).
- KB: el tutor genera al cierre de cada tema una entrada completa y detallada (cabecera + 8 secciones, con autoevaluación de 5 preguntas), pensada para estudiar e imprimir. Se entrega en un bloque de tres backticks; dentro, el código usa tildes (~~~). Nunca cuatro backticks. Sin sección "Mis palabras".
- Aprobación de una entrada: el estudiante responde la autoevaluación sin mirar (>=4/5).
- Al cerrar cada módulo: hoja resumen de una página.
- Fase B de M00 entregada (syllabus 60 h, 4 sub-módulos). Estudiante respondió "Esta todo bien". La Fase C requiere confirmación explícita.

## Entorno
Windows 11 + WSL2 Ubuntu 26.04.1 LTS [NO VERIFICADO]. Ryzen AI 7 350, 16 GB RAM, RTX 5070 Laptop 8 GB. El repo aún NO existe.

## Pendientes
- Verificar con búsqueda al inicio de M00.1: Ubuntu, uv, Python, método de instalación de Docker Engine, licencia del repo.
- Comprobar con la primera entrada KB que las tildes (~~~) se renderizan bien en VS Code y que el método de impresión a PDF funciona.
- Calendario nominal de M00: inicio 2026-12-02; cierre ~2027-01-11 (a 85%: ~2027-01-20). Diciembre-enero puede romper la cadencia: el estudiante avisará de semanas sin sesión.