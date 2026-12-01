# PROGRESS

## Última sesión (26-nov-2026, M0.1, Fase C, Sprint 1.1, Cierre)

## Estado
- Puerta actual: M0.1 (pendiente de S1.2, S1.3, S1.4)
- Última superada: S1.1 completado
- CI: N/A (aún no aplica)
- Tests: N/A (aún no aplica)
- KB pendiente: 0 (entradas 00 y 01 aprobadas por rúbrica)
- Defensa: N/A (M0.1 no tiene defensa; solo puerta específica)

## Horas
- Práctica: 1h estimada en S1.1
- Puerta: 0h (M0.1 no incluye prueba de hoja en blanco)
- Sprint: 1h
- Módulo: 1h
- Acumuladas: 1h vs 2h planificadas (desviación -1h)

## Archivos de configuración copiados
- `.gitignore`: autorado en sesión, auditado y congelado. No copiado de fuente externa.
- `docs/kb/00-wsl2-ubuntu-data-science.md`: autorado en sesión. Fuentes verificadas citadas en sección Temas [PROFUNDIZAR].
- `docs/kb/01-sistema-archivos-linux.md`: autorado en sesión. Fuentes verificadas citadas en sección Temas [PROFUNDIZAR].
- `docs/tutor/PROGRESS.md`: autorado en sesión.
- `setup_ssh.sh`: autorado por el estudiante (fuera del plan).

## Errores recurrentes
- Ninguno por ahora.

## Errores del tutor reconocidos y corregidos
- [IMPORTANTE] 24-nov-2026: indiqué `ls -R` para verificar archivos `.gitkeep`. Error: `ls -R` no muestra dotfiles. Lo correcto es `ls -aR`.
- [MENOR] 24-nov-2026: incluí `mkdir -p` redundante en bloque de corrección cuando las carpetas ya existían.
- [CRÍTICO] 26-nov-2026: entregué la entrada KB dentro de un fence externo de 3 backticks con un fence bash interno de 3 backticks; CommonMark cierra el bloque externo en el primer cierre interno y las secciones 4-7 se renderizaron fuera. Causa: no apliqué la regla de anidación de fences (spec CommonMark 0.31.2, §4.5, ej. 24). Corrección: fence externo de 4 backticks + verificación con grep antes de dar por buena cualquier entrada KB. Impacto descartado el 26-nov-2026 por verificación 7/2.
- [CRÍTICO] 30-nov-2026: entregué la entrada KB 01 sin URLs verificables en la sección Temas [PROFUNDIZAR], violando la regla del prompt maestro ("Fuentes recomendadas: al menos una verificada (libro con ISBN o URL oficial)"). El estudiante lo detectó primero. Corregido con URLs oficiales y fecha de consulta.
- [CRÍTICO] 30-nov-2026: entregué un `.gitignore` calificándolo de "bien estructurado" y en el mismo mensaje le puse un "pero" que implicaba que faltaban reglas. Es una contradicción interna y una falta de rigor. Causa: no hice auditoría previa completa antes de entregar. Corrección permanente: toda entrega de archivo pasa por lista de verificación (¿cubre lo esencial?, ¿es consistente?, ¿lo he probado mentalmente?) antes de salir. Impacto: corregido con `.gitignore` final congelado que incluye excepciones para metadatos en `data/raw/`.
- Regla permanente de formato: toda entrada KB o bloque que contenga código interno se entrega con fence externo de 4 backticks.
- [MENOR] 26-nov-2026: indiqué `lsb_release -a` asumiendo que funcionaría limpio. Arrojó "No LSB modules are available". No es un fallo del plan, es un aviso cosmético.

## Repaso pendiente
- Ninguno.

## Temas [PROFUNDIZAR] añadidos a la KB
- Rendimiento I/O WSL2 (implícito en entradas 00 y 01; pendiente de decidir si merece entrada propia al cerrar M0.1).

## Próxima sesión
- S1.2: Git local. `init`, `status`, `add`, `commit`, `.gitignore` (ya cubierto), log. Conventional Commits. Repo local con 3 commits limpios.
