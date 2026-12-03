# M00-01 · Entorno base: WSL2, uv y Docker Engine

- **Módulo:** M00 · **Tema:** 01
- **Fecha:** 2026-12-03
- **Versiones:** Ubuntu 26.04.1 LTS (codename `resolute`) · `uv` 0.13.12 · Python 3.13.18 · Docker Engine 29.10.1 · Docker Compose v5.8.1
- **Estado:** borrador (pendiente de autoevaluación ≥4/5)

## 1. Qué problema resuelve

Un científico de datos o ingeniero ML que usa Windows como sistema principal necesita un entorno de desarrollo **nativo de Linux** para ejecutar pipelines, tests, Docker, Spark y entrenamiento con GPU. Las soluciones habituales —instalar Python, Docker y dependencias directamente en Windows, o usar Docker Desktop como capa intermedia— introducen fricciones de permisos, velocidad, paths (`C:\` vs `/home/`) y reproducibilidad.

Este tema resuelve tres problemas concretos:

- **Fricción Windows/Linux:** el repo y todas las herramientas viven en el sistema de archivos nativo de Linux dentro de WSL2, no en `/mnt/c/`.
- **Aislamiento de versiones:** el gestor `uv` provee un Python de proyecto aislado del Python del sistema, evitando conflictos con ruedas binarias (`wheels`) de librerías pesadas como PyTorch o NumPy.
- **Contenedores sin intermediarios:** Docker Engine se instala nativo en WSL2 sin Docker Desktop, eliminando la capa propietaria y reduciendo el consumo de RAM en el host Windows.

## 2. Cuándo falla

| Síntoma real en pantalla | Causa probable | Solución |
|---|---|---|
| `docker: permission denied while trying to connect to the Docker daemon socket` | El usuario no pertenece al grupo `docker` o no se ha reiniciado la sesión WSL tras el `usermod -aG`. | `id -nG` para verificar el grupo; cerrar y reabrir la terminal WSL. |
| `Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?` | WSL2 no arranca `dockerd` automáticamente porque `systemd` no está habilitado por defecto. | Ejecutar `sudo service docker start` una vez por sesión WSL. |
| `[sudo] password for rsilva:` seguido de `sudo: Authentication failed` | Contraseña mal escrita (typo). | Repetir el comando; no hay impacto en el sistema. |
| `uv: command not found` | La ruta `~/.local/bin` no está en el `PATH` de la sesión. | Cerrar y reabrir la terminal, o ejecutar `source ~/.local/bin/env`. |
| `error: externally-managed-environment` al usar `pip install` | Ubuntu 26.04 bloquea `pip` sobre el Python del sistema (PEP 668). | Nunca se usa `pip` directo; siempre `uv`. |
| `No matching distribution found for torch` | La versión de Python del proyecto es demasiado nueva y PyTorch no ha publicado wheel. | Fijar Python 3.13.x con `uv`; evitar la última versión estable si aún no tiene soporte. |
| `fatal: not a git repository` | La terminal está fuera del directorio del repo. | `cd ~/data-engineering-ml-portfolio` antes de cualquier comando `git`. |

## 3. Código mínimo clave (ejecutado, salida real del estudiante)

**Ubuntu:**
~~~
rsilva@rpso-wks:~$ lsb_release -a
No LSB modules are available.
Distributor ID: Ubuntu
Description:    Ubuntu 26.04.1 LTS
Release:        26.04
Codename:       resolute
~~~

**uv y Python gestionado:**
~~~
rsilva@rpso-wks:~$ uv --version
uv 0.13.12 (x86_64-unknown-linux-gnu)

rsilva@rpso-wks:~$ uv python install 3.13
Installed Python 3.13.18 in 2.39s
 + cpython-3.13.18-linux-x86_64-gnu (python3.13)
~~~

**Sincronización del entorno virtual del monorepo:**
~~~
rsilva@rpso-wks:~$ uv sync
Using CPython 3.13.18
Creating virtual environment at: .venv
Resolved 26 packages in 1.39s
Prepared 25 packages in 2.26s
Installed 25 packages in 154ms
 + ruff==0.17.6
 + pytest==9.2.0
 + mypy==2.4.1
 + pre-commit==4.7.0
 + ...
~~~

**Docker Engine:**
~~~
rsilva@rpso-wks:~$ sudo service docker start
 * Starting Docker: docker   [ OK ]

rsilva@rpso-wks:~$ docker run --rm hello-world
Hello from Docker!
This message shows that your installation appears to be working correctly.
~~~

## 4. Explicación a stakeholder no técnico

Imagina un chef que trabaja en la cocina de un restaurante con dos espacios: una cocina pequeña y desordenada en su casa (Windows) y una cocina profesional industrial (Linux). El chef **no cocina en la cocina de casa**: allí solo lee recetas y toma notas. Para cocinar, entra por una puerta al taller profesional, donde tiene los cuchillos afilados, el fuego controlado y los contenedores herméticos para guardar ingredientes. Si quisiera cocinar en casa, se quemaría o ensuciaría todo. WSL2 es esa puerta al taller profesional; Docker es el conjunto de contenedores herméticos; `uv` es el organizador que le dice al chef qué cuchillo usar para cada receta sin que se equivoque.

## 5. Cómo se lo enseñaría a un estudiante

> Imagina tu ordenador como un edificio de dos pisos. El piso de abajo es Windows: lo usas para el correo, el PDF del máster y abrir VS Code. El piso de arriba es Linux: es donde realmente se trabaja con datos, código y contenedores. La escalera entre ambos pisos se llama **WSL2**. Cada vez que subes, entras en tu taller (`~/data-engineering-ml-portfolio`). En el taller tienes un armario llamado `.venv` con herramientas aisladas (`uv` lo controla), y un frigorífico industrial llamado **Docker** donde metes ingredientes (imágenes) que puedes sacar congelados cuando los necesitas (contenedores). **Regla de oro:** nunca dejes un cuchillo del taller en el piso de abajo (`/mnt/c`); siempre vuelve al armario antes de cerrar la sesión.

## 6. Definiciones y conceptos clave (glosario)

| Término | Definición breve |
|---|---|
| **WSL2** | Capa de Microsoft que ejecuta un kernel Linux real dentro de Windows, con sistema de archivos propio y acceso a GPU. |
| **Distro** | La distribución de Linux que corre dentro de WSL2. Aquí usamos Ubuntu 26.04.1 LTS (codename `resolute`). |
| **`uv`** | Gestor de paquetes y entornos Python escrito en Rust. Reemplaza a `pip`, `venv`, `pyenv` y `poetry` en un solo binario. |
| **`.venv`** | Entorno virtual aislado en la raíz del proyecto. Contiene el intérprete y las dependencias instaladas por `uv sync`. |
| **`uv.lock`** | Fichero de bloqueo (lockfile). Es la fuente única de verdad sobre qué versión exacta de cada paquete está instalada. |
| **Docker Engine** | El motor (`dockerd`) que gestiona contenedores. Se ejecuta como servicio dentro de WSL2. |
| **Docker Desktop** | Producto comercial con interfaz gráfica. No lo usamos: añadimos Docker Engine directo vía `apt`. |
| **Imagen** | Plantilla de solo lectura (como un snapshot) desde la que se crean los contenedores. Ejemplo: `hello-world:latest`. |
| **Contenedor** | Instancia ejecutable y efímera de una imagen. Se destruye al terminar si se lanza con `--rm`. |
| **Grupo `docker`** | Grupo de Linux cuyos miembros pueden ejecutar `docker` sin `sudo`. Se añade con `usermod -aG docker $USER`. |
| **`systemd`** | Sistema de init de Linux que arranca servicios al boot. WSL2 no lo activa por defecto, por eso `sudo service docker start` es manual. |
| **`/mnt/c`** | Punto de montaje en WSL2 donde se ve el disco `C:\` de Windows. Nunca se guarda el repo aquí. |
| **PEP 668** | Estándar que marca el Python del sistema como "externamente gestionado" para evitar que `pip` lo rompa. |

**Tabla de comandos del tema:**

| Comando | Qué hace | Para qué | Riesgo |
|---|---|---|---|
| `lsb_release -a` | Muestra info de la distro Linux | Confirmar que Ubuntu es 26.04.1 LTS | Nulo |
| `python3 --version` | Versión del Python del sistema | Saber qué no usaremos para el proyecto | Nulo |
| `uv python install 3.13` | Descarga binario aislado de Python 3.13 | Proveer intérprete estable al proyecto | Nulo |
| `uv sync` | Instala/actualiza `.venv` desde `uv.lock` | Materializar el entorno del monorepo | Nulo |
| `sudo service docker start` | Arranca el daemon Docker manualmente | Activar Docker en sesiones WSL2 | Bajo |
| `docker run --rm hello-world` | Ejecuta contenedor efímero de prueba | Verificar instalación end-to-end | Bajo |
| `id -nG` | Lista grupos del usuario actual | Confirmar pertenencia a `docker` | Nulo |
| `git mv` | Mueve archivos preservando historial | Refactorizar sin perder trazabilidad | Bajo |

## 7. Temas [PROFUNDIZAR]

- **[PROFUNDIZAR]: Habilitar `systemd` en WSL2 vía `.wslconfig`.**
  - **Por qué:** evita ejecutar `sudo service docker start` manualmente en cada sesión.
  - **Qué estudiar:** fichero `%USERPROFILE%\.wslconfig`, sección `[wsl2]`, parámetro `systemd=true`; impacto en servicios como SSH y cron.
  - **Fuentes recomendadas:** documentación oficial de Microsoft sobre `.wslconfig` [VERIFICADO: learn.microsoft.com, 2026].
  - **Criterio de dominio:** poder activar `systemd`, reiniciar WSL con `wsl --shutdown` y verificar que `dockerd` arranca solo al abrir la terminal.

- **[PROFUNDIZAR]: Docker rootless (sin `sudo` para `dockerd`).**
  - **Por qué:** mejora el aislamiento de seguridad y elimina la necesidad de ejecutar el daemon como root.
  - **Qué estudiar:** script `dockerd-rootless-setuptool.sh`, requisitos de `uidmap` y `slirp4netns`.
  - **Fuentes recomendadas:** documentación oficial Docker sobre rootless mode [VERIFICADO: docs.docker.com, 2026].
  - **Criterio de dominio:** instalar rootless mode y verificar con `ps -ef | grep dockerd` que el daemon corre con tu UID, no con root.

- **[PROFUNDIZAR]: Comparativa `uv` vs `pip`/`poetry`/`conda`.**
  - **Por qué:** entender por qué se eligió `uv` como herramienta canónica y cuándo un fallback a `conda` es legítimo.
  - **Qué estudiar:** arquitectura de resolución, velocidad de `uv` (Rust), lockfiles deterministas, soporte para paquetes precompilados (wheels) vs compilación desde fuente.
  - **Fuentes recomendadas:** blog oficial de Astral (creadores de `uv`) [VERIFICADO: astral.sh/blog, 2026].
  - **Criterio de dominio:** poder explicar en 2 minutos la diferencia entre `uv pip install`, `uv sync` y `uv add`, y cuál se usa en cada fase del proyecto.

## 8. Autoevaluación

1. ¿Por qué el repo vive en `~/data-engineering-ml-portfolio` y **nunca** en `/mnt/c/`? Menciona al menos dos razones.
2. ¿Qué diferencia hay entre el Python 3.14.4 del sistema Ubuntu y el Python 3.13.18 que instaló `uv`? ¿Por qué elegimos el segundo?
3. ¿Qué comando ejecutas para arrancar Docker al abrir WSL2 y por qué no arranca solo?
4. Después de añadir tu usuario al grupo `docker` con `usermod -aG`, ¿qué debes hacer obligatoriamente para que el cambio tenga efecto?
5. Explica con tus propias palabras qué es `uv.lock` y por qué se versiona en Git junto con `pyproject.toml`.

---

**Respuestas (no mirar hasta responder):**

1. Porque `/mnt/c/` es el sistema de archivos de Windows montado en Linux: es mucho más lento (traducción NTFS↔ext4), tiene problemas de permisos (Windows no respeta bits `chmod`), y contamina el proyecto con caracteres incompatibles con Linux. `~/` es el filesystem nativo de Linux en WSL2, rápido y con permisos POSIX correctos.
2. El Python 3.14.4 es el del sistema Ubuntu; es la versión más reciente pero aún no tiene wheels estables para librerías pesadas como PyTorch compilado con CUDA para Blackwell (sm_120). El Python 3.13.18 es gestionado por `uv`, aislado en `.venv`, estable y totalmente compatible con el ecosistema científico actual.
3. `sudo service docker start`. No arranca solo porque WSL2, por defecto, no tiene `systemd` habilitado (el sistema de init que lanza servicios al boot). El daemon `dockerd` debe iniciarse manualmente cada sesión.
4. Cerrar completamente la terminal WSL2 y volver a abrirla. El cambio de grupo se aplica al crear la nueva sesión de shell, no en la sesión actual.
5. `uv.lock` es el fichero de bloqueo que registra la versión exacta (incluyendo hash) de cada dependencia instalada. Se versiona en Git junto con `pyproject.toml` para garantizar reproducibilidad: cualquier persona (o CI) que ejecute `uv sync` obtendrá exactamente las mismas versiones, sin sorpresas por actualizaciones automáticas.