# Exit Status in C

An **exit status** is an integer value returned by a program when it finishes executing. It indicates whether the program completed successfully or encountered an error.

## Common Exit Status Values

| Value | Meaning |
|---|---|
| `0` | Success: the program executed successfully. |
| `1` | General error (commonly used by convention). |
| Other non-zero values | Indicate an error or a specific failure condition, depending on the program. |

**Important:** In C, the `main()` function can return an integer to indicate the program's exit status to the operating system.

## Example

```c
#include <stdio.h>

int main(void)
{
    printf("Hello, world!\n");
    return 0;
}
```

The statement `return 0;` indicates that the program terminated successfully.

To indicate a failure, you can return a non-zero value:

```c
int main(void)
{
    return 1;
}
```

## Using `EXIT_SUCCESS` and `EXIT_FAILURE`

The `<stdlib.h>` library provides two constants for indicating the program's result:

```c
#include <stdlib.h>

int main(void)
{
    return EXIT_SUCCESS; // Successful termination
}
```

```c
#include <stdlib.h>

int main(void)
{
    return EXIT_FAILURE; // Unsuccessful termination
}
```

`EXIT_SUCCESS` represents successful termination, while `EXIT_FAILURE` represents unsuccessful termination. Their exact numeric values are implementation-defined.

## Checking the Exit Status

On Unix-like systems, including Linux and macOS, you can check the exit status immediately after running a program in Bash:

```bash
./program
echo $?
```

The command `echo $?` prints the exit status of the last executed command.

**Key takeaway:** Return `0` (or `EXIT_SUCCESS`) when a program succeeds, and use a non-zero status (or `EXIT_FAILURE`) to indicate failure.