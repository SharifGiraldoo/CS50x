# Decompilation Process in C

## 1. Introduction

**Decompilation** is the process of analyzing compiled machine code and attempting to reconstruct a higher-level representation of the original program, such as C source code.

When a C program is compiled, its source code is translated into machine code that the processor can execute. Decompilation attempts to reverse part of this transformation.

Unlike compilation, decompilation is generally not a perfect inverse process. Information such as variable names, comments, formatting, and some type information may be lost during compilation.

## 2. Compilation vs. Decompilation

Compilation transforms human-readable source code into an executable representation.

Decompilation analyzes compiled code to produce an approximation of the original source code.

| Process | Input | Output |
|---|---|---|
| Preprocessing | C source files and directives | Expanded source code |
| Compilation | Preprocessed C code | Assembly code or an intermediate representation |
| Assembly | Assembly code | Object file containing machine code |
| Linking | Object files and libraries | Executable file |
| Disassembly | Machine code | Assembly instructions |
| Decompilation | Machine code or executable | Approximate high-level source code |

The distinction between disassembly and decompilation is important:

- **Disassembly** translates machine instructions into assembly language.
- **Decompilation** analyzes those instructions and attempts to reconstruct higher-level constructs, such as loops, conditions, functions, and expressions.

## 3. The Decompilation Process

The following diagram illustrates the relationship between compilation and decompilation.

```text
             COMPILATION

     Source Code (.c)
             |
             v
        Preprocessing
             |
             v
         Compilation
             |
             v
          Assembly
             |
             v
          Linking
             |
             v
       Executable File
          (.exe / ELF)
             |
             |
             v
          DECOMPILATION

       Machine Code
             |
             v
         Disassembly
             |
             v
     Instruction Analysis
             |
             v
    Control-Flow Recovery
             |
             v
      Type and Data Analysis
             |
             v
     Reconstructed C Code
```

This is a conceptual representation. Real decompilers may combine several analysis stages, and they do not necessarily use this exact sequence.

### Step 1: Obtain the compiled executable

The first step is to obtain the executable or object file that contains the compiled program.

For example, consider the following C program:

```c
#include <stdio.h>

int main(void)
{
    int a = 10;
    int b = 20;

    printf("%d\n", a + b);

    return 0;
}
```

Save it as `example.c` and compile it using GCC:

```bash
gcc -O0 -g example.c -o example
```

The command creates an executable named `example` on Linux or another compatible GCC environment.

On Windows, the resulting executable will typically be named `example.exe` if that extension is specified.

The compiler options used above are:

- `-O0`: disables most optimization passes.
- `-g`: includes debugging information, such as source-level variable and line information, where supported.
- `-o example`: specifies the output filename.

Debugging information can make reconstruction easier, but it is not required for decompilation.

### Step 2: Disassemble the executable

Disassembly converts machine instructions into assembly language.

Using GNU `objdump`, run:

```bash
objdump -d example
```

To display the assembly instructions associated with debugging information, when available, use:

```bash
objdump -S example
```

The output of `objdump -d` contains assembly instructions and their corresponding machine-code addresses.

For example, a simplified instruction sequence might look like this:

```asm
mov    $0xa, %eax
add    $0x14, %eax
```

The instructions load the decimal value 10 into a register and add decimal 20.

The exact instructions depend on the target architecture, compiler, compiler version, optimization settings, and surrounding code.

### Step 3: Analyze machine instructions

A decompiler examines the instructions to identify their behavior.

It attempts to determine:

- Which instructions represent arithmetic operations.
- Which instructions access memory.
- Which instructions represent function calls.
- Which registers or memory locations hold variables.
- Where conditional branches and loops occur.
- How functions pass arguments and return values.

For example, an instruction sequence that adds two values and passes the result to a printing function may correspond to an expression such as:

```c
a + b
```

However, the machine instructions may not preserve the original variable names or even the original expression structure.

### Step 4: Recover the control flow

Decompilers analyze jumps, branches, and function calls to reconstruct the program's logical structure.

For example, machine instructions containing conditional branches might be reconstructed as:

```c
if (x > 0)
{
    printf("Positive\n");
}
else
{
    printf("Not positive\n");
}
```

Similarly, backward branches may indicate loops, although identifying the exact original loop construct can be difficult.

A decompiler may reconstruct a `for` loop as a `while` loop or produce a different but functionally equivalent structure.

### Step 5: Infer data types and variables

Machine code primarily manipulates registers, memory addresses, and binary values. C, on the other hand, includes data types such as `int`, `char`, `float`, pointers, and structures.

The decompiler must infer these types from instruction patterns, memory accesses, calling conventions, and other available information.

For example, a machine-code value might represent:

- An integer.
- A pointer.
- A Boolean-like condition.
- An offset within a data structure.

These interpretations are not always unambiguous.

When debugging symbols are available, the decompiler may recover original variable names and types. Without them, it may generate artificial names such as `local_10`, `param_1`, or `undefined4`.

### Step 6: Generate reconstructed C code

After analyzing instructions, control flow, and data types, the decompiler produces an approximation of the original source code.

A reconstructed version of the example program might look like this:

```c
#include <stdio.h>

int main(void)
{
    printf("%d\n", 30);
    return 0;
}
```

This is behaviorally equivalent to the original example for its ordinary execution, but it is not identical to the original source code.

The compiler could have evaluated `a + b` at compile time, especially under optimization, and removed the original variables entirely.

Therefore, decompilation reconstructs program behavior and structure rather than guaranteeing recovery of the original source text.

## 4. Tools for Decompiling C Programs

Several tools support executable analysis and decompilation.

| Tool | Primary purpose | Platform |
|---|---|---|
| Ghidra | Disassembly, decompilation, and reverse engineering | Windows, Linux, macOS |
| IDA Free | Interactive disassembly and decompilation capabilities depending on version | Multiple platforms |
| RetDec | Decompilation framework | Availability depends on the distribution and integration |
| Binary Ninja | Binary analysis and decompilation, depending on edition | Multiple platforms |
| GNU `objdump` | Disassembly and object-file inspection | Multiple platforms |
| GDB | Debugging and examining program execution | Multiple platforms |

For learning purposes, Ghidra is a useful option because it provides both assembly-level analysis and a C-like decompiler view.

GNU `objdump` is useful when the goal is to inspect assembly instructions without reconstructing high-level C code.

## 5. Example: Decompiling a C Program with Ghidra

The following workflow demonstrates a typical process.

1. Compile the C source file:

   ```bash
   gcc -O0 example.c -o example
   ```

2. Install and open Ghidra.

3. Create a new project.

4. Import the compiled executable.

5. Allow Ghidra to analyze the binary.

6. Open the `main` function in the CodeBrowser.

7. Inspect the assembly instructions in the disassembly view.

8. Examine the decompiler view to see the reconstructed C-like code.

9. Compare the reconstructed code with the original source, if available.

10. Identify information that was preserved, transformed, or lost.

The resulting source representation should be treated as an analytical approximation, not necessarily as compilable or identical original C code.

## 6. Why Decompilation Cannot Perfectly Recover the Original Source

Compilation can discard or transform information that decompilation cannot reliably recover.

### Optimization

Consider this program:

```c
int main(void)
{
    int x = 10;
    int y = 20;

    return x + y;
}
```

An optimizing compiler may reduce the function's essential computation to returning the constant value `30`.

A decompiler might consequently produce:

```c
int main(void)
{
    return 30;
}
```

The output preserves the result but not the original variables or addition expression.

### Variable names and comments

Unless debugging information or other metadata preserves them, source-level variable names and comments generally do not exist in the executable.

A variable named `total` might become an anonymous register value or a memory location that the decompiler labels automatically.

### Control structures

Different source-code structures can compile into similar or identical machine instructions.

For example, a loop may be reconstructed using a different loop construct or a sequence of conditional branches.

### Compiler transformations

Compilers may inline functions, eliminate unused variables, reorder instructions, fold constants, and transform loops.

These transformations can make the compiled program structurally different from its source.

### Platform and architecture

Machine instructions depend on the target architecture and compilation settings. An executable compiled for x86-64 cannot be interpreted as if its instructions were intended for ARM without the appropriate architecture-specific analysis.

## 7. Decompilation vs. Reverse Engineering

Decompilation is one technique within the broader discipline of reverse engineering.

Reverse engineering may also include:

- Disassembling executable code.
- Analyzing function calls and imported libraries.
- Inspecting strings and embedded resources.
- Examining file formats and data structures.
- Debugging program execution.
- Studying network behavior and system interactions.
- Reconstructing algorithms and software architecture.

A decompiler provides a higher-level view of the binary, while a complete reverse-engineering investigation may require several tools and techniques.

## 8. Practical Commands

The following commands are useful for exploring a compiled C program on Linux or a compatible environment.

Compile the source:

```bash
gcc example.c -o example
```

Compile with debugging information and no optimization:

```bash
gcc -O0 -g example.c -o example
```

Inspect the file type:

```bash
file example
```

List the executable's symbols:

```bash
nm example
```

Disassemble the executable:

```bash
objdump -d example
```

Inspect assembly alongside source lines, when debugging information is available:

```bash
objdump -S example
```

Inspect strings embedded in the binary:

```bash
strings example
```

These commands provide different views of the compiled program. They do not all perform decompilation: in particular, `objdump` produces assembly, while `strings` extracts printable character sequences.

## 9. Conclusion

Decompilation is the process of analyzing compiled machine code to reconstruct an approximation of the original high-level program.

The process typically involves binary inspection, disassembly, control-flow analysis, data-type inference, and high-level code reconstruction.

Although decompilers can produce readable C-like code, they cannot generally restore the exact original source because compilation may remove or transform information.

The most important distinction is that **compilation translates source code into executable instructions, disassembly translates instructions into assembly, and decompilation attempts to reconstruct higher-level source code from the compiled program.**

## References

- [Ghidra — Software Reverse Engineering Framework](https://ghidra-sre.org/)
- [GNU Binutils — `objdump` documentation](https://sourceware.org/binutils/docs/binutils/objdump.html)
- [GNU Compiler Collection — GCC documentation](https://gcc.gnu.org/onlinedocs/)
- [GDB — GNU Debugger documentation](https://sourceware.org/gdb/documentation/)