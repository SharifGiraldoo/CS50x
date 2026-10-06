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
