# M00-02: Git Flujo Básico (Ramas, Commits, Merges Fast-Forward)

**Módulo:** M00 (Entorno, Git, Python, calidad)  
**Tema:** 02 - Git flujo básico  
**Fecha:** 2026-12-09  
**Versiones verificadas:** Git 2.43+ (Ubuntu 26.04.1 LTS)  
**Estado:** APROBADA (2026-12-09, estudiante sacó 5/5 en autoevaluación)

---

## 1. Qué problema resuelve

El flujo básico de Git (crear rama, commitear cambios, fusionar en línea principal, borrar rama, sincronizar con remoto) es el ciclo de trabajo fundamental para cualquier proyecto colaborativo. Sin dominarlo, el estudiante no puede:

- Aislar trabajo experimental sin afectar la línea principal del proyecto.
- Contribuir a repositorios compartidos mediante Pull Requests.
- Mantener un historial limpio y auditable de cambios.
- Recuperar versiones anteriores del código si algo falla.

Este tema cubre el ciclo completo en un monorepo personal, estableciendo los hábitos que se usarán en todos los módulos posteriores.

---

## 2. Cuándo falla (errores comunes con mensaje real)

### Error 1: `git switch` no reconocido
**Mensaje exacto:**
~~~
git: 'switch' is not a git command. See 'git --help'.
~~~
**Causa:** versión de Git < 2.23 (2019).  
**Solución:** actualizar Git vía `sudo apt install git` o usar `git checkout -b <rama>` como alternativa.

### Error 2: `git branch -d` rechaza borrar rama con commits sin fusionar
**Mensaje exacto:**
~~~
error: The branch 'ejercicio-M00-02-flujo-basico' is not fully merged.
If you are sure you want to delete it, run 'git branch -D ejercicio-M00-02-flujo-basico'.
~~~
**Causa:** la rama tiene commits que no están en `main`. Git protege contra pérdida accidental de trabajo.  
**Solución:** si los commits son intencionales y ya no se necesitan, usar `git branch -D` (mayúscula, requiere confirmación según R13). Si los commits deben preservarse, fusionarlos primero con `git merge`.

### Error 3: `git push` rechazado por divergencia de historial
**Mensaje exacto:**
~~~
! [rejected]        main -> main (fetch first)
error: failed to push some refs to 'github.com:garulso/data-engineering-ml-portfolio.git'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
~~~
**Causa:** el remoto tiene commits que no están en tu rama local (alguien más commiteó, o tú commiteaste en otra máquina).  
**Solución:** ejecutar `git pull --rebase origin main` para traer los commits remotos y reescribir los locales encima, luego `git push`.

### Error 4: archivo no aparece tras `git merge`
**Síntoma:** haces `git merge <rama>` y luego `ls`, pero el archivo nuevo no está visible.  
**Causa:** olvidaste cambiar a la rama destino antes del merge, o el merge fue fast-forward y no creó commit nuevo (el archivo ya estaba en el commit al que apunta la rama fusionada).  
**Solución:** verificar `git log --oneline -3` para confirmar que el puntero avanzó al commit correcto; si no, hacer `git switch <rama-destino>` y repetir el merge.

---

## 3. Código mínimo clave (ejecutado, con salida real)

### Crear rama de ejercicio
~~~bash
git switch -c ejercicio-M00-02-flujo-basico
~~~
**Salida real (2026-12-09):**
~~~
Switched to a new branch 'ejercicio-M00-02-flujo-basico'
~~~

~~~bash
git branch
~~~
**Salida real:**
~~~
* ejercicio-M00-02-flujo-basico
  main
~~~

### Commitear en la rama de ejercicio
~~~bash
echo "# Observación: git switch vs checkout" > docs/kb/observacion-M00-02.md
git add docs/kb/observacion-M00-02.md
git commit -m "docs(kb): add observation on git switch vs checkout"
~~~
**Salida real (fragmento):**
~~~
[ejercicio-M00-02-flujo-basico 9a0b027] docs(kb): add observation on git switch vs checkout
 2 files changed, 111 insertions(+)
 create mode 100644 docs/guias/M00-02-syllabus.md
 create mode 100644 docs/kb/observacion-M00-02.md
~~~

~~~bash
git log --oneline -3
~~~
**Salida real:**
~~~
9a0b027 (HEAD -> ejercicio-M00-02-flujo-basico) docs(kb): add observation on git switch vs checkout
996bcf8 (origin/main, main) docs(tutor) agregar entrada para docs/kb/legacy/
3f86c07 docs(kb): approve M00-01 WSL2+uv+Docker entry, update CONTEXT/PROGRESS
~~~

### Verificar aislamiento de rama
~~~bash
git switch main
ls docs/kb/
~~~
**Salida real:**
~~~
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
M00-01-entorno-wsl2-uv-docker.md  legacy
~~~
**Observación:** `observacion-M00-02.md` **no aparece** en `main`, demostrando que el archivo solo existe en la rama de ejercicio.

### Fusionar rama de ejercicio en main (fast-forward)
~~~bash
git merge ejercicio-M00-02-flujo-basico
~~~
**Salida real:**
~~~
Updating 996bcf8..9a0b027
Fast-forward
 docs/guias/M00-02-syllabus.md | 107 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 docs/kb/observacion-M00-02.md |   4 ++++
 2 files changed, 111 insertions(+)
 create mode 100644 docs/guias/M00-02-syllabus.md
 create mode 100644 docs/kb/observacion-M00-02.md
~~~

~~~bash
git log --oneline -3
ls docs/kb/
~~~
**Salida real:**
~~~
9a0b027 (HEAD -> main, ejercicio-M00-02-flujo-basico) docs(kb): add observation on git switch vs checkout
996bcf8 (origin/main) docs(tutor) agregar entrada para docs/kb/legacy/
3f86c07 docs(kb): approve M00-01 WSL2+uv+Docker entry, update CONTEXT/PROGRESS
M00-01-entorno-wsl2-uv-docker.md  legacy  observacion-M00-02.md
~~~
**Observación:** ahora `main` apunta al mismo commit que la rama de ejercicio (`9a0b027`), y el archivo es visible.

### Borrar rama de ejercicio
~~~bash
git branch -d ejercicio-M00-02-flujo-basico
~~~
**Salida real:**
~~~
Deleted branch ejercicio-M00-02-flujo-basico (was 9a0b027).
~~~

~~~bash
git branch
~~~
**Salida real:**
~~~
* main
~~~

### Sincronizar con GitHub
~~~bash
git push origin main
~~~
**Salida real:**
~~~
Enumerating objects: 11, done.
Counting objects: 100% (11/11), done.
Delta compression using up to 16 threads
Compressing objects: 100% (7/7), done.
Writing objects: 100% (7/7), 4.29 KiB | 879.00 KiB/s, done.
Total 7 (delta 2), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (2/2), completed with 2 local objects.
To github.com:garulso/data-engineering-ml-portfolio.git
   996bcf8..9a0b027  main -> main
~~~

---

## 4. Explicación a stakeholder no técnico (sin jerga)

Imagina que estás escribiendo un libro y quieres probar un capítulo experimental sin arriesgar el manuscrito principal. Git te permite:

1. **Fotocopiar el manuscrito** (crear una rama) para trabajar en tu experimento sin tocar el original.
2. **Escribir y guardar cambios** (commits) en tu fotocopia, manteniendo un registro de cada versión.
3. **Revisar si el experimento funcionó**: si te gusta, pegas las páginas nuevas al manuscrito original (merge); si no, tiras la fotocopia a la basura (borrar rama).
4. **Enviar el manuscrito actualizado a tu editor** (push a GitHub) para que tenga la última versión.

Este ciclo (fotocopiar → escribir → revisar → pegar o tirar → enviar) es el flujo básico que usan todos los desarrolladores profesionales para trabajar en equipo sin perder trabajo ni romper lo que ya funciona.

---

## 5. Cómo se lo enseñaría a un estudiante (3-5 líneas, con analogía)

Piensa en Git como un árbol de decisiones en un videojuego. Cada commit es un punto de guardado. Crear una rama es como explorar una misión secundaria sin afectar la historia principal. Si la misión sale bien, vuelves al punto de guardado principal con los objetos que conseguiste (merge). Si sale mal, simplemente cargas el último guardado de la historia principal y la rama desaparece. El comando `git switch` es tu menú de selección de misiones, y `git branch -d` es borrar una misión secundaria que ya completaste y no necesitas repetir.

---

## 6. Definiciones y conceptos clave (glosario)

| Término | Definición | Ejemplo de uso |
|---------|------------|----------------|
| **Rama (branch)** | Puntero móvil a un commit específico. Permite aislar trabajo sin afectar otras líneas de desarrollo. | `git branch` lista todas las ramas locales. |
| **HEAD** | Puntero especial que indica en qué rama y commit estás trabajando actualmente. | `git log` muestra `(HEAD -> main)` para indicar la rama activa. |
| **Fast-forward** | Tipo de merge que ocurre cuando la rama destino no avanzó desde que creaste la rama fuente. Git simplemente mueve el puntero hacia adelante, sin crear commit de merge. | `git merge ejercicio-M00-02-flujo-basico` reporta `Fast-forward` si `main` no avanzó. |
| **Merge commit** | Commit especial que Git crea cuando fusiona dos ramas que divergieron (ambas tienen commits nuevos). Tiene dos padres en el historial. | Si `main` avanzó mientras trabajabas en tu rama, `git merge` crea un commit de merge. |
| **Staging area** | Área intermedia entre tu directorio de trabajo y el próximo commit. Solo los archivos staged se incluyen en el commit. | `git add archivo.md` mueve el archivo al staging. |
| **Commit** | Snapshot inmutable del estado del proyecto en un momento dado, identificado por un hash SHA-1. | `git commit -m "mensaje"` crea un nuevo commit con los cambios staged. |
| **Remoto (remote)** | Repositorio Git en otro servidor (GitHub, GitLab) que sirve como copia de respaldo y punto de colaboración. | `git remote -v` muestra los remotos configurados. |
| **Push** | Operación que sube commits locales a un remoto, actualizando la rama remota para que coincida con la local. | `git push origin main` sube los commits de `main` a GitHub. |
| **Pull** | Operación que trae commits de un remoto y los fusiona con tu rama local. Equivale a `git fetch` + `git merge`. | `git pull origin main` actualiza tu `main` local con los cambios de GitHub. |
| **`-d` vs `-D`** | Flags para borrar ramas. `-d` (minúscula) es seguro: falla si hay commits sin fusionar. `-D` (mayúscula) fuerza el borrado aunque se pierda trabajo. | `git branch -d rama` es seguro; `git branch -D rama` requiere confirmación según R13. |

### Tabla de comandos del tema

| Comando | Qué hace | Para qué | Riesgo |
|---------|----------|----------|--------|
| `git switch -c <rama>` | Crea una nueva rama y cambia a ella (HEAD apunta a la nueva rama). | Aislar trabajo experimental o de feature sin afectar `main`. | Nulo (no destructivo). |
| `git switch <rama>` | Cambia a una rama existente, actualizando el directorio de trabajo para que coincida con el último commit de esa rama. | Volver a `main` o moverse entre ramas de trabajo. | Bajo (puede perder cambios no commiteados si hay conflictos; Git avisa antes). |
| `git branch` | Lista todas las ramas locales, marcando con `*` la rama activa (HEAD). | Ver en qué rama estás y qué otras ramas existen. | Nulo (solo lectura). |
| `git branch -d <rama>` | Borra una rama local solo si todos sus commits ya están fusionados en `main`. | Limpiar ramas de ejercicio tras completar el trabajo (R16). | Nulo (Git protege contra pérdida accidental). |
| `git add <archivo>` | Mueve cambios del directorio de trabajo al staging area, preparándolos para el próximo commit. | Seleccionar qué cambios incluir en el siguiente commit. | Nulo (no destructivo; se puede deshacer con `git restore --staged`). |
| `git commit -m "<mensaje>"` | Crea un nuevo commit con los cambios staged y el mensaje proporcionado. | Guardar una versión del proyecto en el historial local. | Nulo (no destructivo; el commit queda en el historial). |
| `git log --oneline -N` | Muestra los últimos N commits en formato compacto (hash corto + mensaje, una línea por commit). | Inspeccionar el historial reciente sin saturar la pantalla. | Nulo (solo lectura). |
| `git merge <rama>` | Fusiona los commits de la rama especificada en la rama actual. Si es posible, hace fast-forward; si no, crea merge commit. | Integrar trabajo de una rama de ejercicio o feature en la línea principal. | Bajo (puede generar conflictos si ambas ramas modificaron las mismas líneas; se resuelven manualmente). |
| `git push origin <rama>` | Sube los commits locales de la rama especificada al remoto `origin`. | Sincronizar el trabajo local con GitHub para respaldo y colaboración. | Bajo (falla si el remoto tiene commits divergentes; requiere `git pull` primero). |

---

## 7. Temas [PROFUNDIZAR]

### [PROFUNDIZAR]: Git internals (objetos, refs, packfiles)
- **Por qué:** comprender cómo Git almacena datos internamente (blobs, trees, commits) ayuda a diagnosticar problemas avanzados y optimizar repositorios grandes.
- **Qué estudiar:**
  1. Estructura de objetos Git (`.git/objects/`).
  2. Referencias simbólicas (`HEAD`, ramas, tags).
  3. Packfiles y compresión delta.
- **Fuentes recomendadas:**
  - [Pro Git Book, Chapter 10: Git Internals](https://git-scm.com/book/en/v2/Git-Internals-Plumbing-and-Porcelain) [VERIFICADO: git-scm.com, 2026-12-09]
- **Criterio de dominio:** poder explicar por qué `git gc` reduce el tamaño del repo y cómo Git deduplica contenido idéntico.

### [PROFUNDIZAR]: Estrategias de ramificación (Git Flow, GitHub Flow, Trunk-Based Development)
- **Por qué:** diferentes proyectos usan diferentes estrategias según tamaño de equipo, frecuencia de releases y tolerancia al riesgo.
- **Qué estudiar:**
  1. Git Flow (ramas `develop`, `release`, `hotfix`).
  2. GitHub Flow (solo `main` + ramas feature).
  3. Trunk-Based Development (commits directos a `main` con feature flags).
- **Fuentes recomendadas:**
  - [Atlassian: Comparing Workflow Git](https://www.atlassian.com/git/tutorials/comparing-workflows) [VERIFICADO: atlassian.com, 2026-12-09]
- **Criterio de dominio:** poder justificar por qué elegimos trunk-based simplificado para este monorepo personal y cuándo Git Flow sería más apropiado.

### [PROFUNDIZAR]: `git rebase` vs `git merge`
- **Por qué:** rebase reescribe el historial para mantenerlo lineal, pero puede ser destructivo si se usa incorrectamente.
- **Qué estudiar:**
  1. Diferencia conceptual entre rebase (reescribir) y merge (preservar).
  2. Cuándo usar rebase (limpieza antes de PR) y cuándo no (ramas compartidas).
  3. Riesgos de rebase en ramas públicas.
- **Fuentes recomendadas:**
  - [Atlassian: Merging vs. Rebasing](https://www.atlassian.com/git/tutorials/merging-vs-rebasing) [VERIFICADO: atlassian.com, 2026-12-09]
- **Criterio de dominio:** poder ejecutar `git rebase -i HEAD~3` para squash commits y explicar por qué nunca se hace rebase de commits ya pusheados a ramas compartidas.

---

## 8. Autoevaluación

Responde estas 5 preguntas sin mirar la entrada. Luego verifica tus respuestas al final.

**Pregunta 1:** ¿Qué diferencia hay entre `git branch -d <rama>` y `git branch -D <rama>`, y cuál requiere confirmación explícita según R13?

**Pregunta 2:** Si ejecutas `git merge <rama>` y ves el mensaje `Fast-forward`, ¿qué significa y por qué no se crea un commit de merge?

**Pregunta 3:** ¿Qué comando usarías para verificar qué rama está activa actualmente, y qué símbolo indica cuál es la rama activa en la salida?

**Pregunta 4:** Si haces `git push origin main` y Git rechaza el push con el mensaje `! [rejected] main -> main (fetch first)`, ¿cuál es la causa más probable y cómo la resuelves?

**Pregunta 5:** Explica con una analogía simple qué hace `git switch -c <rama>` en un proyecto.

---

### Respuestas

**Respuesta 1:** `git branch -d` (minúscula) es seguro: Git rechaza el borrado si la rama tiene commits que no están fusionados en `main`, protegiendo contra pérdida accidental de trabajo. `git branch -D` (mayúscula) fuerza el borrado incluso si hay commits sin fusionar, lo que puede destruir trabajo. Según R13, `-D` requiere confirmación explícita del estudiante ("confirmo forzar borrado de <rama>"), mientras que `-d` no requiere confirmación porque es seguro.

**Respuesta 2:** `Fast-forward` significa que la rama destino (por ejemplo, `main`) no avanzó desde que creaste la rama fuente (por ejemplo, `ejercicio-M00-02-flujo-basico`). En lugar de crear un commit de merge con dos padres, Git simplemente mueve el puntero de `main` hacia adelante hasta el último commit de la rama fuente. No se crea commit de merge porque no hay divergencia que resolver: el historial es lineal.

**Respuesta 3:** El comando es `git branch` (sin argumentos). La salida lista todas las ramas locales, y la rama activa se indica con un asterisco (`*`) al inicio de la línea. Por ejemplo: `* main` indica que estás en `main`; `  feature` (sin asterisco) indica que la rama existe pero no está activa.

**Respuesta 4:** La causa más probable es que el remoto `origin` tiene commits en `main` que no están en tu rama local (alguien más commiteó, o tú commiteaste en otra máquina). Git rechaza el push para evitar sobrescribir trabajo ajeno. La solución es ejecutar `git pull --rebase origin main` para traer los commits remotos y reescribir tus commits locales encima, manteniendo el historial lineal. Luego ejecutas `git push origin main` de nuevo.

**Respuesta 5:** `git switch -c <rama>` es como fotocopiar el manuscrito principal de tu libro y empezar a trabajar en la fotocopia. El original (`main`) queda intacto, y tú puedes escribir, borrar y experimentar en la fotocopia sin arriesgar el trabajo que ya funciona. Si el experimento sale bien, pegas las páginas nuevas al original (merge); si sale mal, tiras la fotocopia a la basura (borrar rama).