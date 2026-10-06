# CS50x

Repositorio de mi trabajo del curso CS50x.

## Configuración de la biblioteca CS50

La biblioteca CS50 está integrada localmente en el repositorio:

- `include/cs50.h`: declaraciones y tipos de la biblioteca.
- `lib/cs50.c`: implementación de la biblioteca.
- `.vscode/c_cpp_properties.json`: configura IntelliSense.
- `.vscode/tasks.json`: compila cualquier archivo C abierto junto con la biblioteca CS50.
- `.vscode/launch.json`: permite depurar el archivo C actual con GDB.

### Uso en cualquier archivo C

Cualquier archivo `.c` puede utilizar:

```c
#include <stdio.h>
#include <cs50.h>
```

Por ejemplo:

```c
#include <stdio.h>
#include <cs50.h>

int main(void)
{
    int n = get_int("Number: ");
    printf("You entered %i\n", n);
}
```

### Compilar

Con el archivo `.c` abierto en VS Code:

1. Presiona `Ctrl + Shift + B`.
2. Selecciona `CS50: Build current C file`.

La tarea ejecuta conceptualmente:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic \
    -I ./include \
    archivo.c ./lib/cs50.c \
    -o archivo.exe
```

### Depurar

Presiona `F5`. VS Code compilará primero el archivo mediante la tarea de CS50 y después iniciará GDB.

Requisitos:

- GCC/MinGW.
- GDB.
- Extensión C/C++ de Microsoft para VS Code.

La biblioteca procede del proyecto oficial de CS50: https://github.com/cs50/libcs50
