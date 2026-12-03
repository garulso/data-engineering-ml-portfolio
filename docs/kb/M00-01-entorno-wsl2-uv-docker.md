# M00-01: Entorno WSL2 + uv + Docker Engine

**Módulo:** M00 (Entorno, Git, Python, calidad)  
**Tema:** 01 - Configuración de entorno base  
**Fecha:** 2026-12-02  
**Versiones verificadas:**
- Ubuntu 26.04.1 LTS (codename `resolute`)
- `uv` 0.13.12
- Python 3.13.18 (gestionado por `uv`)
- Docker Engine 29.10.1
- Docker Compose v5.8.1  
**Estado:** APROBADA (2026-12-02, estudiante sacó 5/5 en autoevaluación)

---

## 1. Qué problema resuelve

Un entorno de desarrollo reproducible, aislado y profesional para Data Science, ML y Data Engineering que:
- Vive en WSL2 (Linux nativo) y no en Windows, evitando problemas de compatibilidad con herramientas de la industria.
- Gestiona múltiples versiones de Python sin conflictos, usando `uv` como fuente única de verdad.
- Ejecuta Docker Engine nativo dentro de WSL2, sin depender de Docker Desktop (más pesado y con licencia comercial restrictiva).
- Permite arrancar y detener servicios manualmente cuando sea necesario, sin asumir configuraciones por defecto.

---

## 2. Cuándo falla (errores comunes con mensaje real)

### Error 1: `docker: permission denied while trying to connect to the Docker daemon socket`
**Mensaje exacto:**
~~~
docker: permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock
~~~
**Causa:** el usuario no está en el grupo `docker` o la sesión no se reinició tras añadirlo.  
**Solución:**
~~~bash
sudo usermod -aG docker $USER
exit
# Reabrir terminal WSL2
id -nG  # debe incluir "docker"
~~~

### Error 2: `Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?`
**Mensaje exacto:**
~~~
docker: Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?.
~~~
**Causa:** el daemon `dockerd` no está corriendo. En WSL2, systemd puede estar activo o inactivo según la configuración.  
**Solución:**
~~~bash
sudo service docker start
# o
sudo systemctl start docker
~~~

### Error 3: `uv` no encontrado tras instalación
**Mensaje exacto:**
~~~
Command 'uv' not found
~~~
**Causa:** el binario de `uv` se instaló en `~/.local/bin` pero esa ruta no está en el `PATH` de la sesión actual.  
**Solución:**
~~~bash
source $HOME/.local/bin/env
# o cerrar y reabrir la terminal
~~~

### Error 4: Python del sistema (3.14.4) interfiere con wheels de PyTorch/NumPy
**Síntoma:** al intentar instalar `numpy` o `torch` en Python 3.14, `pip` intenta compilar desde fuente en lugar de usar ruedas binarias precompiladas.  
**Causa:** Python 3.14 es muy reciente (2026) y muchas librerías aún no tienen wheels estables para esa versión.  
**Solución:** usar Python 3.13 gestionado por `uv` para el proyecto. El Python del sistema no se modifica ni se usa.

---

## 3. Código mínimo clave (ejecutado, con salida real)

### Verificación de Ubuntu
~~~bash
lsb_release -a
~~~
**Salida real (2026-12-02):**
~~~
No LSB modules are available.
Distributor ID: Ubuntu
Description:    Ubuntu 26.04.1 LTS
Release:        26.04
Codename:       resolute
~~~

### Instalación de `uv`
~~~bash
curl -LsSf https://astral.sh/uv/install.sh | sh
~~~
**Salida real:**
~~~
Downloading uv...
Installing uv...
uv 0.13.12 was installed successfully!
~~~

### Instalación de Python 3.13 gestionado por `uv`
~~~bash
uv python install 3.13
~~~
**Salida real:**
~~~
Installed Python 3.13.18 in 2.39s
 + cpython-3.13.18-linux-x86_64-gnu (python3.13)
~~~

### Sincronización de dependencias del proyecto
~~~bash
cd ~/data-engineering-ml-portfolio && uv sync
~~~
**Salida real (fragmento):**
~~~
Resolved 26 packages in 1.39s
Installed 25 packages in 154ms
 + pytest==9.2.0
 + ruff==0.17.6
 + mypy==2.4.1
 + pre-commit==4.7.0
~~~

### Instalación de Docker Engine nativo en WSL2
~~~bash
sudo apt-get update && sudo apt-get install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu resolute stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
~~~
**Salida real (fragmento):**
~~~
Setting up docker-ce (5:29.10.1-1~ubuntu.26.04~resolute) ...
Created symlink '/etc/systemd/system/multi-user.target.wants/docker.service'
~~~

### Verificación de Docker
~~~bash
id -nG
~~~
**Salida real:**
~~~
rsilva adm dialout cdrom floppy sudo audio dip video plugdev users netdev docker
~~~

~~~bash
docker --version && docker compose version
~~~
**Salida real:**
~~~
Docker version 29.10.1, build c48360f
Docker Compose version v5.8.1
~~~

~~~bash
sudo service docker start && docker run --rm hello-world
~~~
**Salida real:**
~~~
Hello from Docker!
This message shows that your installation appears to be working correctly.
~~~

### Verificación de arranque automático
~~~bash
systemctl is-enabled docker
~~~
**Salida real:**
~~~
enabled
~~~

---

## 4. Explicación a stakeholder no técnico (sin jerga)

Imagina que estás construyendo una casa. Necesitas:

1. **El terreno (WSL2):** un espacio limpio y controlado donde construir, separado del vecino ruidoso (Windows) que puede interferir con tus herramientas.

2. **La caja de herramientas (uv):** un organizador inteligente que te da exactamente las herramientas que necesitas para cada proyecto, sin mezclar tornillos de diferentes tamaños ni dejar clavos oxidados por ahí.

3. **Los planos (Python 3.13):** las instrucciones estables y probadas que todos los contratistas (librerías como NumPy, PyTorch) saben leer y ejecutar sin problemas.

4. **Los contenedores (Docker):** cajas mágicas donde puedes empaquetar una habitación completa (tu aplicación con todas sus dependencias) y moverla a cualquier casa sin que se rompa nada. Si la caja funciona en tu casa, funcionará en cualquier otra.

Este entorno te permite trabajar como un profesional de la industria, con las mismas herramientas que usan las empresas grandes, pero en tu propia máquina.

---

## 5. Cómo se lo enseñaría a un estudiante (3-5 líneas, con analogía)

Piensa en `uv` como el conserje de un edificio de apartamentos. Cada apartamento (proyecto) tiene su propia nevera (entorno virtual) con ingredientes específicos. El conserje se asegura de que:
- Nunca mezcles ingredientes de diferentes apartamentos.
- Cada apartamento tenga exactamente lo que pidió, sin falta ni sobra.
- Si necesitas un ingrediente raro (Python 3.13), él lo busca y lo trae en segundos.

Docker es como una mudanza: empaquetas todo tu apartamento (código + dependencias + configuración) en una caja etiquetada, y puedes llevarla a cualquier edificio (servidor, laptop de un colega) y abrir la caja: todo estará exactamente igual.

---

## 6. Definiciones y conceptos clave (glosario)

| Término | Definición | Ejemplo de uso |
|---------|------------|----------------|
| **WSL2** | Windows Subsystem for Linux 2: una capa de compatibilidad que ejecuta un kernel Linux real dentro de Windows, con mejor rendimiento que WSL1. | `wsl --install` en PowerShell instala WSL2. |
| **uv** | Gestor de paquetes y entornos virtuales de Python, escrito en Rust, extremadamente rápido. Reemplaza a `pip`, `venv`, `pyenv` y `pip-tools`. | `uv sync` instala todas las dependencias del proyecto. |
| **uv.lock** | Archivo que registra las versiones exactas de todas las dependencias y sus hashes, garantizando reproducibilidad. | Se versiona en Git junto con `pyproject.toml`. |
| **.venv** | Carpeta que contiene el entorno virtual aislado del proyecto, creado por `uv`. | `uv run python script.py` usa el Python de `.venv`. |
| **Docker Engine** | El motor de contenedores que ejecuta imágenes y crea contenedores. Incluye `dockerd` (daemon) y `docker` (cliente CLI). | `docker run nginx` ejecuta un contenedor con Nginx. |
| **Docker Compose** | Herramienta para definir y ejecutar aplicaciones multi-contenedor usando un archivo YAML. | `docker compose up` levanta todos los servicios definidos en `docker-compose.yml`. |
| **systemd** | Sistema de inicialización y gestión de servicios en Linux. Controla qué servicios arrancan al iniciar el sistema. | `systemctl status docker` muestra el estado del daemon Docker. |
| **systemctl** | Comando para interactuar con systemd: iniciar, detener, habilitar o deshabilitar servicios. | `sudo systemctl enable docker` hace que Docker arranque solo. |
| **service** | Comando legacy para gestionar servicios. En sistemas con systemd, delega en `systemctl`. | `sudo service docker start` es equivalente a `sudo systemctl start docker`. |
| **grupo docker** | Grupo de usuarios de Linux que tienen permiso para ejecutar comandos Docker sin `sudo`. | `sudo usermod -aG docker $USER` añade tu usuario al grupo. |

### Tabla de comandos del tema

| Comando | Qué hace | Para qué | Riesgo |
|---------|----------|----------|--------|
| `lsb_release -a` | Muestra información de la distribución Linux instalada. | Verificar la versión de Ubuntu en WSL2. | Nulo (solo lectura). |
| `curl -LsSf URL \| sh` | Descarga un script y lo ejecuta directamente. | Instalar `uv` desde el sitio oficial. | Bajo (ejecuta código externo; verificar URL). |
| `uv python install 3.13` | Descarga e instala Python 3.13 gestionado por `uv`. | Tener una versión estable de Python para el proyecto. | Nulo (no modifica el sistema). |
| `uv sync` | Lee `pyproject.toml` y `uv.lock`, crea `.venv` e instala dependencias. | Materializar el entorno virtual del proyecto. | Nulo (solo afecta a la carpeta del proyecto). |
| `sudo apt-get update` | Actualiza los índices de paquetes locales. | Preparar el sistema para instalar software nuevo. | Bajo (requiere contraseña sudo). |
| `sudo apt-get install -y docker-ce ...` | Instala Docker Engine y plugins desde el repositorio oficial. | Tener Docker nativo en WSL2. | Bajo (instala paquetes de sistema). |
| `sudo usermod -aG docker $USER` | Añade el usuario actual al grupo `docker`. | Ejecutar Docker sin `sudo`. | Bajo (requiere reiniciar sesión para surtir efecto). |
| `sudo service docker start` | Arranca manualmente el daemon Docker. | Iniciar Docker si no arrancó solo. | Nulo (no destructivo). |
| `docker run --rm hello-world` | Ejecuta un contenedor efímero que imprime un mensaje de verificación. | Confirmar que Docker funciona de extremo a extremo. | Nulo (no destructivo). |
| `systemctl is-enabled docker` | Verifica si Docker arranca automáticamente al iniciar el sistema. | Decidir si hace falta `enable`. | Nulo (solo lectura). |
| `id -nG` | Lista todos los grupos a los que pertenece el usuario actual. | Confirmar que el grupo `docker` está activo. | Nulo (solo lectura). |

---

## 7. Temas [PROFUNDIZAR]

### [PROFUNDIZAR]: Configuración avanzada de `.wslconfig`
- **Por qué:** WSL2 puede consumir toda la RAM de Windows si no se limita, afectando el rendimiento del sistema host.
- **Qué estudiar:**
  1. Parámetros `memory`, `processors`, `swap` en `.wslconfig`.
  2. Cómo reiniciar WSL2 para aplicar cambios (`wsl --shutdown` en PowerShell).
  3. Impacto en el rendimiento de Docker y Spark.
- **Fuentes recomendadas:**
  - [Documentación oficial de Microsoft - Advanced settings configuration in WSL](https://learn.microsoft.com/en-us/windows/wsl/wsl-config) [VERIFICADO: 2026-12-02]
- **Criterio de dominio:** poder explicar por qué limitar WSL2 a 8 GB de RAM es necesario en una máquina con 16 GB totales, y cómo aplicar ese cambio sin perder datos.

### [PROFUNDIZAR]: `uv` vs otros gestores (Poetry, Pipenv, Conda)
- **Por qué:** entender por qué elegimos `uv` sobre alternativas populares ayuda a justificar decisiones técnicas en entrevistas.
- **Qué estudiar:**
  1. Velocidad comparativa (benchmarks de `uv` vs `pip` vs `poetry`).
  2. Diferencias en resolución de dependencias (resolución SAT vs backtracking).
  3. Compatibilidad con `pyproject.toml` y estándares PEP.
- **Fuentes recomendadas:**
  - [Documentación oficial de uv - Comparison with other tools](https://docs.astral.sh/uv/#comparison-with-other-tools) [VERIFICADO: 2026-12-02]
- **Criterio de dominio:** poder listar 3 ventajas concretas de `uv` sobre Poetry y explicar cuándo Poetry podría ser preferible.

### [PROFUNDIZAR]: Docker rootless en WSL2
- **Por qué:** ejecutar Docker sin privilegios de root mejora la seguridad, especialmente en entornos compartidos.
- **Qué estudiar:**
  1. Qué es Docker rootless y cómo se configura.
  2. Limitaciones de rootless (puertos < 1024, ciertas capacidades de red).
  3. Cuándo es recomendable y cuándo no.
- **Fuentes recomendadas:**
  - [Documentación oficial de Docker - Run the Docker daemon as a non-root user (Rootless mode)](https://docs.docker.com/engine/security/rootless/) [VERIFICADO: 2026-12-02]
- **Criterio de dominio:** poder explicar la diferencia entre el grupo `docker` (acceso al socket) y Docker rootless (ejecutar el daemon sin root), y cuándo usar cada uno.

---

## 8. Autoevaluación

Responde estas 5 preguntas sin mirar la entrada. Luego verifica tus respuestas al final.

**Pregunta 1:** ¿Por qué usamos Python 3.13 gestionado por `uv` en lugar del Python 3.14.4 que viene con Ubuntu 26.04?

**Pregunta 2:** Después de ejecutar `sudo usermod -aG docker $USER`, ¿qué debes hacer antes de poder usar `docker run hello-world` sin `sudo`?

**Pregunta 3:** ¿Qué comando usarías para verificar si Docker arranca automáticamente al iniciar WSL2, y qué salida esperas ver si ya está configurado correctamente?

**Pregunta 4:** Si ejecutas `docker run hello-world` y ves el error `Cannot connect to the Docker daemon`, ¿cuál es la causa más probable y cómo la resuelves?

**Pregunta 5:** Explica con una analogía simple qué hace `uv sync` en un proyecto.

---

### Respuestas

**Respuesta 1:** Python 3.14 es muy reciente (2026) y muchas librerías críticas (NumPy, PyTorch) aún no tienen ruedas binarias (wheels) estables para esa versión, lo que obliga a compilar desde fuente y puede fallar. Python 3.13 es estable y tiene soporte completo del ecosistema de Data Science/ML.

**Respuesta 2:** Debes cerrar la sesión WSL2 (con `exit` o cerrando la terminal) y abrirla de nuevo. Linux carga los grupos al iniciar la sesión; aunque ya estás en el grupo `docker`, tu terminal actual aún no lo sabe hasta que la reinicies.

**Respuesta 3:** El comando es `systemctl is-enabled docker`. Si Docker está configurado para arrancar automáticamente, la salida será `enabled`. Si no lo está, será `disabled` y tendrás que ejecutar `sudo systemctl enable docker`.

**Respuesta 4:** La causa más probable es que el daemon `dockerd` no está corriendo. En WSL2, systemd puede no arrancar automáticamente todos los servicios. La solución es ejecutar `sudo service docker start` o `sudo systemctl start docker` para iniciar el daemon manualmente.

**Respuesta 5:** `uv sync` es como el conserje de un edificio que lee la lista de compras del apartamento (el archivo `pyproject.toml`), revisa qué ingredientes ya están en la nevera (el archivo `uv.lock`), compra lo que falta, y organiza todo en la nevera del apartamento (la carpeta `.venv`) para que el chef (tu código) pueda cocinar sin salir a comprar nada.