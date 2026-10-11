# The Compilation Process in C

When you write a C program, the source code must be translated into a form the computer can execute. This process is commonly described in four stages:

1. **Preprocessing**
2. **Compilation**
3. **Assembly**
4. **Linking**

For example, a source file named `hello.c` can be transformed into an executable program through these stages.

## Overview

```text
hello.c
   |
   v
Preprocessing
   |
   v
Expanded source code
   |
   v
Compilation
   |
   v
Assembly code
   |
   v
Assembling
   |
   v
Object file (hello.o)
   |
   v
Linking
   |
   v
Executable program
```

The exact intermediate files and commands depend on the compiler and platform. The stages are conceptually distinct even when a compiler driver runs them all in one command.

## 1. Preprocessing

The preprocessor handles directives that begin with `#`, before the compiler proper analyzes the C program.

Its main tasks include:

- **Including header files:** `#include <stdio.h>` inserts the relevant declarations from the header into the preprocessed source.
- **Expanding macros:** `#define PI 3.14159` allows uses of `PI` to be replaced with the macro's replacement text.
- **Handling conditional compilation:** directives such as `#if`, `#ifdef`, `#ifndef`, `#else`, and `#endif` control which source sections are retained.
- **Removing comments:** comments are removed during translation, while whitespace is handled according to the language's translation rules.

Example:

```c
#include <stdio.h>

#define MESSAGE "Hello, world!"

int main(void)
{
    printf("%s\n", MESSAGE);
    return 0;
}
```

The preprocessor expands the header inclusion and replaces `MESSAGE` with `"Hello, world!"`. The result is still C source code; it is not yet machine code.

With GCC or Clang, you can inspect the preprocessed output with:

```bash
gcc -E hello.c -o hello.i
# or
clang -E hello.c -o hello.i
```

## 2. Compilation

The compiler proper parses the preprocessed C code, checks its syntax and semantics, and translates it into a lower-level representation—commonly assembly language for this simplified model.

Typical work includes:

- **Lexical and syntactic analysis:** recognizing tokens and checking whether they form valid C syntax.
- **Semantic analysis:** checking matters such as types, declarations, and valid uses of expressions.
- **Optimization:** optionally transforming the program to improve speed or reduce code size, depending on optimization settings.
- **Code generation:** producing target-specific assembly or another intermediate representation.

For example, a missing semicolon or incompatible types may cause an error during compilation.

To stop after this stage and save assembly output:

```bash
gcc -S hello.i -o hello.s
# or, directly from the original source:
clang -S hello.c -o hello.s
```

The `.s` file contains assembly language for the selected target architecture. Assembly syntax and output vary by compiler, operating system, and CPU architecture.

## 3. Assembling

The assembler translates assembly instructions into machine-code bytes and stores them in an **object file**.

An object file commonly contains:

- Machine-code sections.
- Data sections.
- Symbol information, such as names of functions and global variables.
- Relocation information that allows addresses to be resolved later.
- Debug information, if requested.

An object file is generally not a complete executable. It may refer to functions or variables whose definitions are in other object files or libraries.

Create an object file with:

```bash
gcc -c hello.s -o hello.o
# or, directly from C while stopping before linking:
clang -c hello.c -o hello.o
```

The `-c` option tells GCC or Clang to compile the source into an object file without performing the final link.

## 4. Linking

The linker combines object files and libraries into an executable or another kind of binary.

Its main responsibilities include:

- **Symbol resolution:** matching references to functions and variables with their definitions.
- **Relocation:** adjusting address-dependent references to account for where code and data are placed.
- **Library integration:** incorporating required library code or recording dependencies on shared libraries, depending on the linking model.
- **Executable generation:** producing the final binary in the platform's executable format.

For example, a call to `printf` refers to a function provided by the C standard library. The linker and the platform's runtime-loading mechanisms ensure that the reference can be resolved appropriately. The exact behavior differs between static and dynamic linking and across operating systems.

Link an object file with:

```bash
gcc hello.o -o hello
# or
clang hello.o -o hello
```

If a required definition cannot be found, the linker may report an error such as an **undefined reference** or **unresolved external symbol**.

## Run the Program

On Linux or macOS, run the executable from the current directory with:

```bash
./hello
```

On Windows, the output is commonly named `hello.exe`:

```powershell
.\hello.exe
```

Expected output:

```text
Hello, world!
```

## Run All Stages with One Command

Usually, you do not need to run each stage manually. The compiler driver invokes the required tools for you:

```bash
gcc hello.c -o hello
# or
clang hello.c -o hello
```

On many Unix-like toolchains, omitting `-o hello` produces a default executable named `a.out`:

```bash
clang hello.c
./a.out
```

This default is toolchain- and platform-dependent; Windows toolchains commonly use a `.exe` filename.

## Useful Compiler Options

| Option | Purpose |
|---|---|
| `-E` | Run preprocessing only and print the result. Use `-o file.i` to save it. |
| `-S` | Compile to assembly and stop before assembling. |
| `-c` | Produce an object file and stop before linking. |
| `-o filename` | Choose the output filename. |

A common way to inspect each stage with GCC or Clang is:

```bash
gcc -E hello.c -o hello.i  # Preprocessing
gcc -S hello.i -o hello.s  # Compilation to assembly
gcc -c hello.s -o hello.o  # Assembling
gcc hello.o -o hello       # Linking
```

The same general workflow applies to Clang:

```bash
clang -E hello.c -o hello.i
clang -S hello.i -o hello.s
clang -c hello.s -o hello.o
clang hello.o -o hello
```

## Common Errors by Stage

| Stage | Example problem | Typical result |
|---|---|---|
| Preprocessing | A header cannot be found | Missing-header error |
| Compilation | Invalid syntax or incompatible types | Compiler diagnostic |
| Assembling | Invalid assembly syntax or unsupported instruction | Assembler diagnostic |
| Linking | A function or variable definition is missing | Undefined reference or unresolved symbol |

## Key Takeaway

Preprocessing prepares the source code, compilation analyzes and translates it, assembling creates object code, and linking combines the necessary object files and libraries into a program.

In everyday use, a single command such as `gcc hello.c -o hello` or `clang hello.c -o hello` runs these stages through the compiler driver.