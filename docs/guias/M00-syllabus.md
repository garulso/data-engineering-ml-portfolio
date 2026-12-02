# Syllabus M00 · Entorno, Git, Python y calidad (v1.0, Fase B)

Fecha: 2026-12-01 · Horas del módulo: 60 (incluyen 4 puertas de 1,5 h = 6 h)

## 1. Auditoría respecto a la malla UCJC

Origen: no existe asignatura equivalente. Se audita contra el prerrequisito declarado por el máster ("conocimiento básico previo de programación") y contra tu diagnóstico de la sesión 1.

| Aspecto | Pregunta | Respuesta |
|---|---|---|
| Se mantiene | ¿Qué fundamentos no caducan? | Línea de comandos, control de versiones con Git, modelo mental de entornos aislados, pruebas automáticas. |
| Se actualiza | ¿Qué cambió desde 2024-2025? | Gestión con uv (pyproject + lockfile) en lugar de pip/conda sueltos; ruff en lugar de flake8/black/isort por separado; CUDA sobre WSL2 con GPU Blackwell. [NO VERIFICADO: confirmar versiones en M0.1] |
| Se añade | ¿Qué no existía en la malla? | WSL2, SSH, GitHub Actions, pre-commit, detección de secretos, estructura de repo reproducible. |
| Se reduce | ¿Qué profundidad sobra? | Administración de sistemas Linux, Git avanzado (rebase interactivo, submódulos), personalización de shell. |
| Se elimina o pasa a contexto | ¿Qué es obsoleto? | Anaconda Navigator, notebooks `.ipynb` versionados, instalación de herramientas de datos en Windows. |
| Evidencia | Fuente o razón de perfil | Razón de perfil: Python y Git en cero, terminal parcial (diagnóstico #7: 0,5/1). Reglas del prompt: entorno WSL2, uv, repo congelado. Fuentes oficiales en la sección 8. |

## 2. Objetivos medibles

Al cerrar M00 puedo, sin ayuda de IA y sin notas:

1. Moverme, crear, copiar, buscar y borrar archivos en la terminal de WSL2, explicando cada comando.
2. Crear un repo, hacer commits atómicos (Conventional Commits), ramas, fusiones y un PR, y resolver un conflicto de fusión.
3. Autenticarme en GitHub por SSH.
4. Crear un proyecto con uv, escribir funciones Python simples en `src/<package>/` e importarlas desde un script.
5. Escribir tests con pytest, pasar ruff y ver un CI verde en GitHub Actions.
6. Verificar la GPU en WSL (`nvidia-smi`, `torch.cuda.is_available()`, capacidad (12, 0)).
7. Demostrar que ningún secreto entra al repo (hook activo).

## 3. Qué entra y qué no

| Entra | No entra |
|---|---|
| Terminal bash en WSL2, permisos, tuberías básicas | Shell scripting avanzado |
| Git local y remoto, ramas, PR, conflictos | Rebase interactivo, filter-branch |
| Python mínimo: tipos, funciones, listas, diccionarios, módulos, errores | POO avanzada, decoradores, async |
| uv, pyproject, lockfile, `.python-version` | conda/Miniforge (solo si surge una necesidad documentada) |
| pytest, ruff, pre-commit, detección de secretos, GitHub Actions básico | mypy (empieza en M1) |
| `.wslconfig`, verificación de GPU | Entrenar modelos (empieza en M5-M6) |

## 4. Sprints y horas

| Sub-módulo | Contenido | Horas totales | Puerta (incluida) | Puerta específica |
|---|---|---|---|---|
| M00.1 | WSL2, terminal, VS Code Remote-WSL, Git local, SSH, repo inicial | 18 | 1,5 | Repo creado en `~/`, push por SSH, estructura base y `.gitignore` correctos. |
| M00.2 | Ramas, merge, conflicto provocado, PR, Conventional Commits | 10 | 1,5 | Resuelvo un conflicto nuevo y completo un PR, narrando cada paso. |
| M00.3 | Python mínimo, uv, `src/`, GPU, `.wslconfig` | 20 | 1,5 | Hoja en blanco: script que importa una función propia desde `src/`, corre con uv, y verificación de GPU. |
| M00.4 | pytest, ruff, pre-commit, secretos, GitHub Actions | 12 | 1,5 | Hoja en blanco: CI verde, tests propios, hook de secretos bloqueando un secreto de prueba. |
| **Total** | | **60** | **6** | |

Las horas de puerta salen de la práctica del sprint (regla del prompt).

## 5. Calendario nominal (10 h/semana, sin festivos)

Inicio propuesto: miércoles 2-dic-2026. Estimación, no promesa.

| Hito | Acumulado | Fecha nominal | Con adherencia 85 % |
|---|---|---|---|
| Puerta M00.1 | 18 h | ~14-dic | ~18-dic |
| Puerta M00.2 | 28 h | ~21-dic | ~28-dic |
| Puerta M00.3 | 48 h | ~4-ene-2027 | ~12-ene |
| Puerta M00.4 / cierre M00 | 60 h | ~11-ene-2027 | ~20-ene |

## 6. Criterios de salida del módulo

- 4 puertas superadas con su evidencia pegada (salida real de comandos, no afirmaciones).
- CI verde y hook de secretos activo.
- KB: todas las entradas de M00 aprobadas por la rúbrica de 7 secciones.
- 1 pieza didáctica en español (≤800 palabras) en `docs/didactica/`.
- Checkpoint de repo: `git status`, `git log --oneline -5`, `ls`.

## 7. Riesgos

| Riesgo | Severidad | Mitigación |
|---|---|---|
| PyTorch aún sin ruedas estables para sm_120 o versión CUDA distinta de la esperada | IMPORTANTE | Verificar con búsqueda al inicio de M00.3. Si falla, la puerta no es válida hasta resolverlo. |
| WSL2 consume RAM de más (16 GB totales) | IMPORTANTE | `.wslconfig` con memory=8GB y swap=8GB en M00.3. |
| Operaciones destructivas de Git por inexperiencia | IMPORTANTE | Regla 15: tu "confirmo" literal. Ramas con `git branch -d`. |
| Tentación de copiar soluciones o usar IA para escribir código | IMPORTANTE | Regla 2 hasta cerrar M00.4. Escalera de pistas. |
| Cinco años sin práctica: frustración y abandono temprano | IMPORTANTE | Sesiones con repaso activo de 20 min; ejercicios cortos y tests que dan retroalimentación inmediata. |
| Versiones de herramientas inventadas por el tutor | CRÍTICO | Regla 4: [VERIFICADO] o [NO VERIFICADO]. Nada se instala sin verificar. |

## 8. Tema, nivel objetivo y justificación

Máximo 2-3 temas en "Avanzado". En M00 no hay ninguno.

| Tema | Nivel objetivo | Justificación |
|---|---|---|
| Terminal Linux | Intermedio | Todo el trabajo posterior ocurre ahí. |
| Git local y ramas | Intermedio | Historia limpia y auditable es parte del portfolio. |
| Git remoto, PR, conflictos | Intermedio | Es el flujo real de trabajo en equipo. |
| SSH | Básico | Basta con generar claves y autenticar. |
| Python mínimo | Básico | M01 y M02 lo profundizan con datos. |
| uv y entornos reproducibles | Intermedio | El lockfile es la fuente de verdad del plan. |
| pytest | Intermedio | Los tests validan tus ejercicios desde el día 1. |
| ruff, pre-commit | Básico | Calidad automática sin curva alta. |
| Detección de secretos | Básico | Un solo hook activo y probado. |
| GitHub Actions | Básico | Un workflow de CI mínimo. |
| GPU en WSL2 | Básico | Solo verificación, no entrenamiento. |

## 9. Temas [PROFUNDIZAR]

Todas las fuentes están como [NO VERIFICADO] hasta que se compruebe su estado actual con búsqueda.

- [PROFUNDIZAR]: Modelo mental de Git (objetos, commits, ramas como punteros).
  - Por qué: entender el modelo evita comandos destructivos por miedo o por copia.
  - Qué estudiar: grafo de commits, HEAD, diferencia entre merge y rebase.
  - Fuentes recomendadas: Pro Git, https://git-scm.com/book [NO VERIFICADO].
  - Criterio de dominio: dibujar el grafo tras una secuencia de comandos y predecir el resultado.
- [PROFUNDIZAR]: Reproducibilidad de entornos con uv.
  - Por qué: uv.lock es la fuente de verdad de todo el plan.
  - Qué estudiar: pyproject.toml, grupos de dependencias, `uv sync`, versiones de Python.
  - Fuentes recomendadas: https://docs.astral.sh/uv/ [NO VERIFICADO].
  - Criterio de dominio: reconstruir el entorno desde cero en una carpeta limpia y explicar qué hace el lockfile.
- [PROFUNDIZAR]: Terminal y permisos en Linux.
  - Por qué: diagnóstico #7 mostró dominio parcial.
  - Qué estudiar: rutas absolutas/relativas, permisos rwx, tuberías y redirección.
  - Fuentes recomendadas: The Linux Command Line, W. Shotts (ISBN 978-1593279523) [NO VERIFICADO].
  - Criterio de dominio: explicar sin notas qué hace una línea de comandos compuesta de tres piezas.
- [PROFUNDIZAR]: GPU en WSL2 y compatibilidad CUDA.
  - Por qué: Blackwell es reciente y la compatibilidad cambia rápido.
  - Qué estudiar: rol del driver de Windows, versión de CUDA de las ruedas de PyTorch, capacidad de cómputo.
  - Fuentes recomendadas: https://learn.microsoft.com/windows/wsl/ y https://pytorch.org/get-started/locally/ [NO VERIFICADO].
  - Criterio de dominio: diagnosticar por qué `torch.cuda.is_available()` devolvería False.
- [PROFUNDIZAR]: Integración continua mínima.
  - Por qué: CI verde es requisito de puerta en todos los módulos.
  - Qué estudiar: estructura de un workflow, jobs, pasos, caché de uv.
  - Fuentes recomendadas: https://docs.github.com/actions [NO VERIFICADO].
  - Criterio de dominio: leer un fallo de CI y localizar la causa.