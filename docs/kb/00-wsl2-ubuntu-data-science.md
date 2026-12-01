# Qué es WSL2 y por qué Ubuntu para Data Science

## ¿Qué problema resuelve?

Permite ejecutar un entorno Linux real (Ubuntu) dentro de Windows sin dual-boot ni máquina virtual completa. Para Data Science elimina la fricción de instalar herramientas que solo funcionan en Linux: Docker Engine nativo, Spark, toolkits de CUDA, utilidades de línea de comandos. Windows queda para navegar, leer y editar; Ubuntu WSL2 para todo lo demás.

## ¿Cuándo falla?

- **Rendimiento degradado en `/mnt/c`:** DrvFs (sistema de archivos de Windows montado en WSL) es mucho más lento que ext4 nativo. Git, tests y pipelines sufren. Regla: todo el repo vive en `~/`, nunca en `/mnt/c/...`.
- **Permisos POSIX emulados:** en `/mnt/c` los permisos de archivo no se comportan igual que en Linux. Scripts y llaves SSH pueden dar errores de permisos aunque `chmod` diga lo contrario.
- **Memoria sin límite:** WSL2 consume RAM del host sin tope por defecto. En un equipo de 16 GB, un contenedor pesado o un entrenamiento pueden colapsar Windows. Solución: `.wslconfig` con `memory=8GB` y `swap=8GB`.
- **Driver NVIDIA:** el driver se instala en Windows. Dentro de Ubuntu no se instala driver. Si `nvidia-smi` falla en WSL, el problema está en el puente Windows-WSL, no en la distro.

## Código mínimo clave

Ejecutado y con salida esperada real.

**En PowerShell (Windows):**

```
wsl --status
```

Salida esperada: `Default Version: 2` y `Default Distribution: Ubuntu`.

**En Ubuntu WSL2:**

```
uname -r
```

Salida esperada: `6.18.58.1-microsoft-standard-WSL2` (o similar; lo importante es el sufijo `microsoft-standard-WSL2`).

```
cat /etc/os-release | head -2
```

Salida esperada:

```
PRETTY_NAME="Ubuntu 26.04.1 LTS"
NAME="Ubuntu"
```

```
free -h
```

Salida esperada: memoria total que refleje el límite de `.wslconfig` (por ejemplo, `total 7.7Gi` si está limitada a 8 GB).

## Explicación a stakeholder no técnico

WSL2 es como tener un taller de herramientas pesadas dentro de tu oficina. No necesitas salir a la calle ni construir otro edificio: hay una puerta que conecta la oficina (Windows) con el taller (Linux). Las herramientas pesadas se quedan en el taller porque es donde funcionan bien; la oficina se usa para escribir, leer y navegar.

## Cómo se lo enseñaría a un estudiante

Imagina que Windows es tu escritorio con café y silla cómoda, y Linux es el taller con sierras y taladros. WSL2 es la puerta entre ambos. Si llevas el taladro al escritorio (`/mnt/c`), funciona pero estorba y va lento. Si trabajas en el taller (`~/`), todo fluye. La regla es simple: el escritorio para pensar, el taller para construir.

## Definiciones y conceptos clave

- **WSL2:** Windows Subsystem for Linux, versión 2. Usa un kernel Linux real gestionado por Microsoft.
- **DrvFs:** sistema de archivos que monta discos de Windows (`/mnt/c`, `/mnt/d`) dentro de WSL. Más lento que ext4 nativo.
- **ext4 virtual:** filesystem nativo de la distro WSL2, almacenado en un archivo VHDX. Rápido y con permisos POSIX completos.
- **`.wslconfig`:** archivo en `C:\Users\<usuario>\.wslconfig` que limita RAM, swap y CPUs de WSL2.
- **CUDA en WSL2:** el driver NVIDIA se instala en Windows; WSL2 lo expone al kernel Linux. No se instala driver dentro de Ubuntu.
- **VHDX:** formato de disco virtual de Hyper-V donde WSL2 guarda el filesystem de la distro. Crece dinámicamente.

## Temas [PROFUNDIZAR]

1. **Jerarquía de directorios FHS y rendimiento DrvFs vs ext4.**
   - Por qué: entender por qué `~/` es rápido y `/mnt/c` es lento evita horas de fricción.
   - Qué estudiar: FHS (Filesystem Hierarchy Standard), montaje de DrvFs, benchmark con `time`.
   - Fuente: Ubuntu documentation (documentation.ubuntu.com) y Microsoft Learn WSL (learn.microsoft.com/windows/wsl).
   - Criterio de dominio: demostrar con `time` que crear 1.000 archivos en `~/` es más rápido que en `/mnt/c`, y explicar por qué.

2. **Configuración de `.wslconfig` y límites de memoria.**
   - Por qué: 16 GB de RAM es el cuello de botella real del equipo.
   - Qué estudiar: directivas `memory`, `swap`, `processors`; verificación con `free -h`.
   - Fuente: Microsoft Learn, guía oficial de `.wslconfig` (learn.microsoft.com/windows/wsl/wsl-config).
   - Criterio de dominio: editar `.wslconfig`, reiniciar WSL2 (`wsl --shutdown`) y verificar el nuevo límite con `free -h`.