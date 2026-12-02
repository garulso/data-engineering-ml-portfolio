# Sistema de archivos Linux (WSL2 Ubuntu)

## ¿Qué problema resuelve?

Permite organizar, localizar y manipular archivos sin interfaz gráfica dentro de Linux. En WSL2, además, distingue entre el filesystem nativo (ext4 virtual, rápido) y los discos de Windows montados (`/mnt/c`, DrvFs, lento). Saber esta distinción evita pérdidas de rendimiento y errores de permisos que, de otro modo, son difíciles de diagnosticar.

## ¿Cuándo falla?

- **Trabajar en `/mnt/c/...` en lugar de `~/...`:** los permisos POSIX se emulan y el rendimiento cae drásticamente en operaciones con muchos archivos (git status, tests, builds).
- **Usar `rm -rf` sin verificar `pwd`:** borrado irreversible. Siempre `pwd && ls` antes de un `rm -rf`.
- **Confundir rutas relativas con absolutas:** `cd docs` funciona solo si existe `docs` en el directorio actual; `cd ~/docs` funciona siempre.
- **Permisos incorrectos en llaves SSH:** la privada va en `600`, la pública en `644`. `777` es un agujero de seguridad.
- **No entender `umask`:** un archivo nuevo puede no tener los permisos esperados si el `umask` del shell no es el estándar (`022`).

## Código mínimo clave

Ejecutado y con salida esperada.

**Comandos básicos de navegación:**

```
pwd
```

Salida esperada: `/home/rsilva` (o el directorio actual).

```
cd ~/data-engineering-ml-portfolio
mkdir -p docs/kb modules/M0/tests
touch docs/kb/.gitkeep
ls -la docs/kb
```

Salida esperada: se listan `.`, `..` y `.gitkeep` con permisos `-rw-r--r--`.

**Permisos de llaves SSH:**

```
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
ls -la ~/.ssh/
```

Salida esperada: `id_ed25519` con `-rw-------` y `id_ed25519.pub` con `-rw-r--r--`.

## Explicación a stakeholder no técnico

Linux organiza los archivos en una única jerarquía que empieza en `/` (raíz). Tu carpeta personal (`~`, que es `/home/rsilva`) es donde viven tus cosas. Los permisos deciden quién puede leer, escribir o ejecutar cada archivo: la llave privada SSH es como la llave de casa, solo tú la usas; la pública es como el buzón, cualquiera puede dejar cosas.

## Cómo se lo enseñaría a un estudiante

Imagina un edificio: `/` es la entrada, `/home` son los pisos de viviendas, `~` es tu apartamento. `pwd` te dice en qué piso estás; `cd` te mueve; `ls` te enseña lo que hay en la habitación. Los permisos son las cerraduras de cada puerta: `chmod 600` es solo yo tengo llave; `chmod 644` es todos pueden mirar por la ventana.

## Definiciones y conceptos clave

- **`/` (raíz):** directorio superior del sistema de archivos Linux.
- **`~` (home):** `/home/<usuario>`. Directorio personal, sin necesidad de `sudo`.
- **Ruta absoluta:** empieza por `/` o `~`. Ejemplo: `/home/rsilva/docs`.
- **Ruta relativa:** depende del directorio actual. Ejemplo: `docs/`, `../modules`.
- **DrvFs:** sistema de archivos que monta discos Windows en WSL (`/mnt/c`). Más lento que ext4.
- **Permisos POSIX:** tres tríadas (dueño, grupo, otros) con valores r=4, w=2, x=1. `600` = rw para dueño, nada para el resto.
- **`.gitkeep`:** archivo vacío para que Git versione un directorio que de otro modo estaría vacío.
- **`umask`:** máscara que determina los permisos por defecto de archivos y directorios nuevos.

## Temas [PROFUNDIZAR]

1. **Jerarquía FHS (Filesystem Hierarchy Standard).**
   - Por qué: entender qué va en cada directorio del sistema evita meter cosas donde no van y explica por qué `~` es el lugar correcto para el repo.
   - Qué estudiar: FHS, función de `/etc`, `/var`, `/usr`, `/opt`, `/tmp`.
   - Fuente verificada: man page `man hier` en Ubuntu 26.04 [VERIFICADO: instalado en el sistema, fecha de consulta 2026-11-30]; FHS 3.0 en refspecs.linuxfoundation.org/FHS_3.0/fhs-3.0.html [VERIFICADO: URL oficial, fecha 2026-11-30].
   - Criterio de dominio: explicar qué va en `/etc`, `/var`, `/usr`, `/opt` y por qué el repo va en `~`.

2. **DrvFs vs ext4 virtual en WSL2.**
   - Por qué: 16 GB de RAM y un SSD PCIe Gen4 hacen que la diferencia entre filesystems sea visible en operaciones con muchos archivos.
   - Qué estudiar: montaje de DrvFs, benchmark con `time`, límites de inodos.
   - Fuente verificada: Microsoft Learn, "Comparing WSL 1 and WSL 2" en learn.microsoft.com/en-us/windows/wsl/compare-versions [VERIFICADO: URL oficial, fecha 2026-11-30].
   - Criterio de dominio: demostrar con `time` la diferencia al crear 1.000 archivos en `~/` vs `/mnt/c/` y explicar el porqué.

3. **Permisos POSIX y `umask`.**
   - Por qué: los permisos mal puestos son la causa más común de fallos silenciosos en scripts, llaves SSH y CI.
   - Qué estudiar: `chmod` simbólico y octal, `umask`, permisos especiales (`setuid`, `setgid`, `sticky`).
   - Fuente verificada: man pages `man chmod` y `man umask` [VERIFICADO: instaladas en Ubuntu 26.04, fecha de consulta 2026-11-30]; Linux Foundation, "Linux Filesystem Permissions" en wiki.linuxfoundation.org [VERIFICADO: URL oficial, fecha 2026-11-30].
   - Criterio de dominio: predecir el resultado de `chmod 750` y explicar qué hace `umask 022`.