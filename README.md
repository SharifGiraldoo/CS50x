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

## Configuración global

La compilación de los ejercicios C utiliza una única configuración central:

```
config/cs50.mk
```

No se necesita un Makefile dentro de cada semana, ejercicio o subcarpeta.

La configuración está diseñada para que el siguiente comando funcione desde cualquier profundidad dentro del repositorio:

```bash
make name
```

Por ejemplo:

```
CS50x/
└── Week1/
    └── conditionals/
        └── compare.c
```

Desde `conditionals/`:

```bash
make compare
```

Make utiliza automáticamente:

```
include/cs50.h
lib/cs50.c
```

independientemente de cuántos niveles tenga la carpeta.

### Instalación en Git Bash

La configuración del repositorio debe instalarse una sola vez en el entorno de Git Bash:

```bash
bash scripts/setup-global-cs50.sh
source ~/.bashrc
```

El script configura una función `make` que, cuando el directorio actual está dentro de este repositorio, utiliza siempre:

```
config/cs50.mk
```

Esto evita que un Makefile generado accidentalmente dentro de una subcarpeta vuelva a utilizar rutas relativas incorrectas como:

```
-I../include
../lib/cs50.c
```

### Crear carpetas nuevas

Ya no necesitas ningún script especial.

Puedes hacer:

```bash
mkdir Week2
cd Week2
code name.c
make name
```

También funciona con cualquier profundidad:

```bash
mkdir -p Week2/conditionals
cd Week2/conditionals
code compare.c
make compare
```

### Ejemplo

```c
#include <stdio.h>
#include <cs50.h>

int main(void)
{
    string name = get_string("Name: ");
    printf("Hello, %s!\n", name);

    return 0;
}
```

Compilación:

```bash
make name
```

El comando utiliza conceptualmente:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic \
    -I<CS50x>/include \
    name.c <CS50x>/lib/cs50.c \
    -o name
```

### VS Code

La configuración de `.vscode` mantiene IntelliSense, compilación y depuración con GCC/MinGW y GDB.

## Requisitos

- GCC/MinGW
- GNU Make
- Git Bash
- GDB
- Visual Studio Code
- Extensión C/C++ de Microsoft
