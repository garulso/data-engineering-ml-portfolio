# Git básico

## ¿Qué problema resuelve?

Git permite versionar el código y los documentos de un proyecto, guardar una historia de cambios y colaborar sin pisarse. Sin Git, un repo de Data Science se convierte en una carpeta con copias tipo `notebook_v2_final_definitivo.ipynb`. Git da trazabilidad, reversibilidad y trabajo en paralelo sin conflicto.

## ¿Cuándo falla?

- No hacer commits pequeños: un commit de 500 archivos es imposible de revisar y de revertir selectivamente.
- Mensajes pobres: `git commit -m "cosas"` no dice nada. Conventional Commits existe para evitar esto.
- Commitear secretos: `.env`, claves, tokens. El `.gitignore` está para evitarlo, pero también hay que revisar antes de `git add`.
- Trabajar en `main`: para cambios no triviales, usar ramas. `main` debe estar siempre en estado estable.
- No saber deshacer: `git reset --hard` sin pensar borra trabajo. `git reflog` es la red de seguridad.

## Código mínimo clave

Ejecutado y con salida esperada.

**Inicializar un repo y primer commit:**

```
mkdir mi-repo && cd mi-repo
git init
git config user.name "rsilva"
git config user.email "garulsilva@gmail.com"
echo "# mi-repo" > README.md
git add README.md
git commit -m "docs: add README"
git log --oneline -1
```

Salida esperada: `git init` dice `Initialized empty Git repository`; el commit crea un hash; `git log` muestra `docs: add README`.

**Ver estado y diferencias:**

```
git status
git diff
```

Salida esperada: `git status` muestra archivos modificados o `nothing to commit`; `git diff` muestra líneas cambiadas.

## Explicación a stakeholder no técnico

Git es como el historial de versiones de un documento compartido, pero para todo un proyecto. Cada vez que guardas un cambio, Git guarda una foto del estado completo. Si algo se rompe, puedes volver a una foto anterior. Si dos personas trabajan a la vez, Git junta los cambios y avisa si hay conflicto.

## Cómo se lo enseñaría a un estudiante

Imagina un cuaderno de dibujo. Cada vez que terminas un dibujo, le pones una etiqueta con la fecha y una descripción. Git es ese cuaderno con etiquetas automáticas, y además te deja volver a cualquier página anterior sin borrar las siguientes. La regla es simple: cambios pequeños, etiquetas claras (commits), y nunca arrancar una página nueva sin saber qué había antes.

## Definiciones y conceptos clave

- Repo: directorio versionado por Git, con subdirectorio `.git/` que guarda la historia.
- Commit: foto del estado del repo en un momento dado, con hash único y mensaje.
- Staging area: zona intermedia entre el working tree y el commit (`git add`).
- Rama (branch): línea de desarrollo independiente. `main` es la principal.
- Merge: integración de una rama en otra.
- Conflicto: dos ramas modifican la misma línea y Git no sabe cuál elegir.
- Conventional Commits: formato `tipo(alcance): descripción`. Tipos: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`, `ci`, `build`, `perf`, `style`.
- `.gitignore`: archivo que lista patrones que Git no debe versionar.

## Temas [PROFUNDIZAR]

1. **Conventional Commits y automatización de changelogs.**
   - Por qué: mensajes consistentes permiten generar changelogs y versionado semántico automático.
   - Qué estudiar: tipos de commit, `commitlint`, `semantic-release`.
   - Fuente verificada: conventionalcommits.org [VERIFICADO: URL oficial, fecha 2026-11-30].
   - Criterio de dominio: escribir un mensaje `feat(api): add health endpoint` y explicar por qué es `feat` y no `fix`.

2. **`git reflog` como red de seguridad.**
   - Por qué: `git reset --hard` es destructivo, pero `git reflog` recupera commits "perdidos".
   - Qué estudiar: `git reflog`, `git checkout <hash>`, recuperación tras reset.
   - Fuente verificada: git-scm.com/docs/git-reflog [VERIFICADO: URL oficial, fecha 2026-11-30].
   - Criterio de dominio: recuperar un commit tras un `reset --hard` accidental usando `git reflog`.