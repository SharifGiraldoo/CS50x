# CS50x

Repositorio de mi trabajo del curso CS50x.

## Biblioteca CS50

La biblioteca CS50 está integrada localmente:

- `include/cs50.h`: header de CS50.
- `lib/cs50.c`: implementación de CS50.

Cualquier programa C puede utilizar:

```c
#include <stdio.h>
#include <cs50.h>
```

## Crear nuevas carpetas

Para que una nueva carpeta permita ejecutar directamente:

```bash
make name
```

desde dentro de ella, créala usando:

```bash
./scripts/new-folder.sh Week2
```

Por ejemplo:

```bash
./scripts/new-folder.sh Week2
cd Week2
code name.c
make name
./name.exe
```

El script copia automáticamente el Makefile configurado para utilizar:

```
../include/cs50.h
../lib/cs50.c
```

## Compilación desde la raíz

También puedes compilar sin entrar en la carpeta:

```bash
make DIR=Week1 TARGET=name
```

Esto es equivalente a compilar:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic -Iinclude Week1/name.c lib/cs50.c -o Week1/name
```

## VS Code

La configuración de `.vscode` proporciona IntelliSense, compilación y depuración con GCC/MinGW y GDB.

## Requisitos

- GCC/MinGW
- GNU Make
- GDB
- Visual Studio Code
- Extensión C/C++ de Microsoft


## Configuración global recomendada

La configuración global permite que GNU Make encuentre CS50 incluso cuando trabajas en una carpeta que no contiene ningún Makefile.

Una vez por equipo, ejecuta desde la raíz del repositorio en Git Bash:

```bash
bash scripts/setup-global-cs50.sh
source ~/.bashrc
```

Después puedes crear cualquier carpeta normalmente:

```bash
mkdir Week2
mkdir Week3
cd Week2
code name.c
make name
```

No es necesario copiar un Makefile a `Week2`, `Week3` ni a ninguna carpeta futura.

La configuración utiliza `MAKEFILES`, una funcionalidad de GNU Make que permite cargar un makefile adicional desde el entorno. El archivo `config/cs50.mk` agrega automáticamente `include/` a la búsqueda de headers y enlaza `lib/cs50.c`.

Además, el script configura `C_INCLUDE_PATH`, por lo que GCC puede encontrar `<cs50.h>` incluso cuando se ejecuta directamente desde otra carpeta.

Ejemplo:

```bash
cd Week2
gcc name.c ../lib/cs50.c -o name
```

Para el flujo habitual, usa simplemente:

```bash
make name
```

### Regla importante

Esto requiere ejecutar la instalación una sola vez en tu Git Bash. El repositorio puede contener la configuración, pero no puede modificar por sí mismo el entorno de tu sistema operativo.

Una vez añadido a `~/.bashrc`, las nuevas carpetas que crees en el futuro heredarán la configuración automáticamente.
