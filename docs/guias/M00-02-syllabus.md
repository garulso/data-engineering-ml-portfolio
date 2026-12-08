# M00-02: Git Básico (Ramas, Merges, Conflictos, PRs)

**Módulo:** M00 (Entorno, Git, Python, calidad)
**Sub-módulo:** 02 - Git básico
**Duración estimada:** 15 h (4 sesiones de 3-4 h + 1,5 h puerta)
**Inicio nominal:** 2026-12-03 (Miércoles)
**Cierre nominal:** 2026-12-12 (Viernes, puerta)
**Prerrequisitos:** M00.1 completada (entorno WSL2 + Docker verificado, KB M00-01 aprobada 5/5)
**Estado:** BORRADOR (pendiente confirmación explícita del estudiante)

---

## 1. Auditoría UCJC (sección 13 del Prompt Maestro)

| Aspecto | Pregunta obligatoria | Respuesta |
|---|---|---|
| **Se mantiene** | ¿Qué fundamentos no caducan? | Git como sistema de control de versiones distribuido; modelo de datos (commits como snapshots, ramas como punteros móviles, merges como DAG); flujo básico (working directory → staging → commit); Conventional Commits como convención legible. |
| **Se actualiza** | ¿Qué versiones, herramientas o prácticas cambiaron desde 2024-2025? | Conventional Commits v1.0.0 sigue vigente [NO VERIFICADO: se confirma en primer sprint]; `git switch` reemplaza a `git checkout` para cambiar de rama desde Git 2.23 (2019) y se consolida como práctica estándar en 2026 [NO VERIFICADO: se confirma]; GitHub PR templates con reviewers automáticos. |
| **Se añade** | ¿Qué temas no existían en la malla original? | Estrategia de ramas para monorepo personal (trunk-based simplificado, no git-flow); resolución de conflictos en archivos generados (`uv.lock`, `pyproject.toml`); PRs con evidencia reproducible (lint limpio, tests si aplican); hooks de pre-commit con ruff desde el día 1 de Git. |
| **Se reduce** | ¿Qué profundidad es innecesaria para este perfil? | Git avanzado (rebase interactivo profundo, `git bisect`, submodules, worktrees, `filter-repo`) pasa a [PROFUNDIZAR]; git-flow completo es excesivo para monorepo personal. |
| **Se elimina o pasa a contexto** | ¿Qué es obsoleto o histórico? | Nada. Git es herramienta fundamental y vigente. SVN y Mercurial pasan a contexto histórico con mención de una frase. |
| **Evidencia** | Para cada cambio, una fuente verificada o razón de perfil explícita. | [NO VERIFICADO: conventionalcommits.org, git-scm.com/docs/git-switch, GitHub docs sobre PR templates]. Razón de perfil: el estudiante es docente universitario e investigador, necesita Git colaborativo sólido pero no ingeniería de release compleja. |

---

## 2. Tabla Tema / Nivel objetivo / Justificación

**Regla dura:** máximo 2-3 temas en "Avanzado" por módulo. Cumplida (2/10).

| # | Tema | Nivel | Justificación |
|---|---|---|---|
| 1 | Git básico (init, add, commit, status, log) | Repaso | Ya dominado según diagnóstico (staging, snapshot, ramas como punteros). Se comprime a 30 min con ejercicio rápido de validación. |
| 2 | Ramas (branch, switch, checkout -b) | Repaso | Ya dominado conceptualmente. Se valida con un ejercicio de creación y limpieza de rama. |
| 3 | Merges y fast-forward | Intermedio | Operación común en trunk-based; el estudiante debe leer el grafo y distinguir entre merge commit y fast-forward. |
| 4 | Conflictos de merge (resolución manual) | Intermedio | Habilidad crítica sin evidencia de dominio previo; bloquea cualquier colaboración si no se sabe resolver. |
| 5 | Pull Requests en GitHub | Intermedio | Sin evidencia previa (respondió "No"). Estándar de industria para revisión y evidencia reproducible. |
| 6 | Conventional Commits | Intermedio | Estándar de facto en 2026; mejora legibilidad del historial y permite generación automática de CHANGELOG. |
| 7 | Hooks de pre-commit (ruff, detección de secretos de prueba) | Intermedio | Calidad desde el día 1; automatiza lint antes de cada commit. |
| 8 | Estrategia de ramas (trunk-based simplificado) | Intermedio | Adecuado para monorepo personal; evita la complejidad innecesaria de git-flow. |
| 9 | Rebase básico (squash, rebase -i ligero) | Avanzado | Útil para limpiar historial antes de PR; no esencial para cerrar M00.2. |
| 10 | Git internals (objetos, refs, packfiles, MERGE_HEAD) | Avanzado | Comprensión profunda; opcional para perfil híbrido DS/ML/DE. |

**Temas avanzados (2/10):** cumplen la regla dura.

---

## 3. Objetivos medibles (criterios de salida)

Al cerrar M00.2, el estudiante debe poder **hacer esto sin mirar la KB**:

1. **Crear una rama de ejercicio** con `git switch -c ejercicio-M00-02-<tema>` y borrarla con `git branch -d` tras fusionar (R16: creación y borrado en el mismo bloque).
2. **Generar un conflicto intencional** entre dos ramas (misma línea en un mismo archivo), identificar los marcadores `<<<<<<<`, `=======`, `>>>>>>>`, resolverlo manualmente y commitear la resolución.
3. **Abrir un PR en GitHub** desde una rama feature a `main`, con título en Conventional Commits, descripción mínima y al menos 3 commits.
4. **Fusionar el PR** vía merge commit (no squash, no rebase) y borrar la rama remota y local.
5. **Configurar pre-commit** con al menos dos hooks (ruff para lint, un hook de detección de secretos de prueba) y demostrar que bloquea un commit con problemas.
6. **Explicar la diferencia** entre merge commit, fast-forward y rebase a un stakeholder no técnico con una analogía.

---

## 4. Horas por sprint

| Sprint | Fecha nominal | Horas | Contenido |
|---|---|---|---|
| Sprint 1 | 2026-12-03 (Mié) | 3 h | Repaso rápido (temas 1-2, 30 min); primer flujo merge fast-forward; primera rama de ejercicio; 2 commits y fusión con fast-forward. |
| Sprint 2 | 2026-12-06 (Sáb) | 4 h | Merges con commit y conflictos (temas 3-4); ejercicio de conflicto intencional; resolución, commit, merge commit. |
| Sprint 3 | 2026-12-10 (Mié) | 3 h | PRs y Conventional Commits (temas 5-6); primer PR real en el monorepo desde una rama feature. |
| Sprint 4 | 2026-12-11 (Jue, sesión corta opcional) | 3 h | Hooks de pre-commit y estrategia de ramas (temas 7-8); configuración, prueba de bloqueo y limpieza. |
| Puerta | 2026-12-12 (Vie) | 1,5 h | Ejercicio completo: rama, conflicto, PR, fusión, limpieza, push. |
| **Total** | | **14,5 h** | Reserva implícita de 0,5 h para imprevistos. |

**Nota sobre calendario:** si el jueves 11 no es viable, el Sprint 4 se fusiona con la mañana del viernes 12 y la puerta pasa al lunes 15. El estudiante avisa con 24 h de antelación.

---

## 5. Calendario de puertas

- **Puerta de M00.2:** 2026-12-12 (o 2026-12-15 si se pospone).
- **Requisitos:**
  - KB completa de M00.2 (4 entradas, una por sprint) aprobadas con >=4/5 en autoevaluación.
  - Hoja resumen de M00.2 (una página).
  - 1 pieza didáctica en español (<=800 palabras) sobre resolución de conflictos de merge.
  - Tres pruebas: hoja en blanco (NO aplica aún; se pospone a M00.3), defensa escrita (10 preguntas sobre Git), defensa oral grabada (10 preguntas).
- **Duración de puerta:** 1,5 h (sale del presupuesto del Sprint 4, no suma al total).

---

## 6. Qué entra y qué NO entra

**ENTRA:**
- Comandos: `git init`, `git add`, `git commit`, `git status`, `git log`, `git branch`, `git switch`, `git checkout -b`, `git merge`, `git pull`, `git push`, `git remote`, `git fetch`, `git diff`, `git stash` (básico).
- Conceptos: working directory, staging, snapshot, rama como puntero, merge commit, fast-forward, conflicto, markers de conflicto, HEAD, remoto, upstream, Conventional Commits, trunk-based simplificado.
- Herramientas: pre-commit framework con ruff y un hook de detección de secretos de prueba.
- Plataforma: GitHub PRs vía web y CLI mínimo (`gh pr create` si se instala).

**NO ENTRA (pasa a [PROFUNDIZAR] o a módulos posteriores):**
- `git rebase` interactivo profundo (squash y fixup sí entran en Sprint 3 como limpieza básica; cherry-pick, rebase onto, no).
- `git bisect`, `git filter-repo`, `git worktree`, `git submodule`.
- Git-flow, GitHub flow, trunk-based a escala (varias ramas de release).
- CI/CD en GitHub Actions (entra en M00.4).
- Hooks del lado servidor (pre-receive, post-receive).
- Estrategias de versionado semántico automatizado.

---

## 7. Riesgos residuales

|