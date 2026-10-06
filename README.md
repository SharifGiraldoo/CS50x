# CS50x

Repositorio de mi trabajo del curso CS50x.

## Biblioteca CS50

La biblioteca CS50 está integrada localmente:

- `include/cs50.h`: header de CS50.
- `lib/cs50.c`: implementación de CS50.

Cualquier archivo C puede utilizar:

```c
#include <stdio.h>
#include <cs50.h>
```

## Configuración de VS Code

El proyecto está preparado para Windows + MSYS2 MinGW64 + VS Code.

La extensión oficial de Microsoft C/C++ obtiene las rutas de los headers estándar a partir del compilador configurado y utiliza `include/cs50.h` como header del proyecto.

Los archivos relevantes son:

- `.vscode/c_cpp_properties.json`: IntelliSense.
- `.vscode/settings.json`: compilador y variables del terminal.
- `.vscode/tasks.json`: compilación del archivo C actual junto con `lib/cs50.c`.
- `.vscode/launch.json`: depuración con GDB.
- `.vscode/extensions.json`: recomienda la extensión oficial C/C++.

## Compilar desde cualquier carpeta

No necesitas copiar un Makefile a cada directorio.

Una vez cargadas las variables de entorno, GNU Make puede utilizar sus reglas C internas:

```bash
make compare
```

desde:

```
Week1/
Week1/conditionals/
Week2/
Week2/arrays/
cualquier otra subcarpeta/
```

Las variables `CPPFLAGS` y `LDLIBS` apuntan respectivamente a:

```
include/
lib/cs50.c
```

## Configuración de Git Bash

Para una terminal de Git Bash externa a VS Code, ejecuta una sola vez desde la raíz:

```bash
source scripts/setup-global-cs50.sh
```

Después, una nueva sesión de Git Bash cargará la configuración mediante `~/.bashrc`.

Dentro de VS Code, el terminal integrado recibe automáticamente estas variables desde `.vscode/settings.json`.

## Diagnóstico completo

Si GCC o los headers no funcionan, ejecuta:

```bash
bash scripts/check-toolchain.sh
```

El script comprueba:

1. que GCC exista;
2. cuáles son sus directorios de búsqueda de headers;
3. que `stdio.h` sea encontrado por GCC;
4. que `cs50.h` sea encontrado;
5. que `lib/cs50.c` pueda enlazarse.

Si esta prueba falla, el problema está en la instalación de GCC/MSYS2 y no en el código del repositorio.

## Compilar desde VS Code

Con cualquier archivo `.c` abierto:

```
Ctrl + Shift + B
```

elige:

```
CS50x: Build current C file
```

La tarea ejecuta conceptualmente:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic     -I<CS50x>/include     archivo.c     <CS50x>/lib/cs50.c     -o archivo.exe
```

## Depurar

Presiona:

```
F5
```

VS Code compila primero el archivo actual y después inicia GDB.

## Requisitos

- Windows
- MSYS2 MinGW64
- GCC
- GNU Make
- GDB
- Visual Studio Code
- Microsoft C/C++ extension
