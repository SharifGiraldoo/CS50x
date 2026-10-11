# Bytes, Code, and Data Storage in Memory in C

## 1. Introduction

To understand how C programs work, it is essential to understand how computers represent information, how compiled instructions are stored, and how variables occupy memory.

A computer stores information using binary digits called **bits**. A bit can have one of two values: `0` or `1`. Bits are grouped into bytes, and bytes are used to represent machine instructions, numbers, characters, and other forms of data.

C provides tools such as variables, pointers, arrays, and structures that allow programmers to work with memory.

This document explains:

- How bits and bytes represent information.
- How compiled C code is stored in memory.
- How variables and data are represented.
- How the stack and heap work.
- How pointers and memory addresses operate.
- How to inspect memory using C programs.

## 2. Bits and Bytes

### 2.1 What is a bit?

A **bit** (binary digit) is the smallest unit of information in the binary representation used by digital computers.

A bit has two possible values:

- `0`
- `1`

Electronic circuits can represent these values using distinguishable physical states, such as voltage ranges.

### 2.2 What is a byte?

A **byte** consists of eight bits on modern general-purpose systems and in the C implementation model used by ordinary platforms.

One byte can represent \(2^8 = 256\) different bit patterns, ranging from `00000000` to `11111111`.

Therefore, an unsigned 8-bit value can represent integers from 0 to 255.

### Graphical representation

```text
                  1 BYTE = 8 BITS

          +------+------+------+------+------+------+------+------+
          | Bit 7| Bit 6| Bit 5| Bit 4| Bit 3| Bit 2| Bit 1| Bit 0|
          +------+------+------+------+------+------+------+------+
          |  1   |  0   |  0   |  0   |  0   |  0   |  0   |  1   |
          +------+------+------+------+------+------+------+------+

          Binary representation: 10000001
          Decimal representation: 129
```

Each bit contributes a power of two depending on its position.

For example:

\[
10000001_2 = 1(2^7)+1(2^0)=128+1=129
\]

### 2.3 Bits, bytes, and larger units

| Unit | Size |
|---|---:|
| Bit | One binary digit |
| Nibble | 4 bits |
| Byte | 8 bits |
| Kilobyte (KB) | 1,000 bytes |
| Kibibyte (KiB) | 1,024 bytes |
| Megabyte (MB) | 1,000,000 bytes |
| Mebibyte (MiB) | 1,048,576 bytes |
| Gigabyte (GB) | 1,000,000,000 bytes |
| Gibibyte (GiB) | 1,073,741,824 bytes |

In C, `sizeof(char)` is always `1`, and one C byte is the unit used to measure object sizes. On modern systems, a C byte is eight bits, although the C standard does not require this on every conceivable implementation.

## 3. How Computers Represent Data

Everything a program manipulates must have a representation that the computer can process.

The same bit pattern can have different meanings depending on its interpretation.

For example:

```text
Bits: 01000001
```

This pattern can represent:

- The unsigned integer `65`.
- The character `'A'` in ASCII-compatible encodings.
- A portion of a larger integer or another data object.

The bits themselves do not specify their meaning. The program, data type, encoding, and hardware conventions determine how they are interpreted.

### Example: Integer representation

Consider:

```c
unsigned char value = 65;
```

On a system with eight-bit bytes, the value can be represented as:

```text
Decimal: 65

Binary:
01000001

Memory:
+--------+
|01000001|
+--------+
   1 byte
```

The declaration creates an object named `value` whose value is `65`.

### Example: Character representation

Consider:

```c
char letter = 'A';
```

On an ASCII-compatible system, the character `'A'` has the numeric encoding `65`.

Its representation is therefore commonly:

```text
'A'
 |
 v
Decimal 65
 |
 v
01000001
 |
 v
One byte of memory
```

The C standard does not require every system to use ASCII, so the numeric value depends on the execution character set.

## 4. From C Source Code to Machine Instructions

When writing a program, the programmer works with source code. The processor, however, executes machine instructions rather than directly executing ordinary C source text.

A compiler transforms the source code into an executable representation.

### Compilation pipeline

```text
       C SOURCE CODE
         example.c
             |
             v
     +----------------+
     | Preprocessor   |
     +----------------+
             |
             v
     +----------------+
     | Compiler       |
     +----------------+
             |
             v
     +----------------+
     | Assembler      |
     +----------------+
             |
             v
     +----------------+
     | Object File    |
     +----------------+
             |
             v
     +----------------+
     | Linker         |
     +----------------+
             |
             v
     +----------------+
     | Executable     |
     +----------------+
             |
             v
     +----------------+
     | Operating      |
     | System Loader  |
     +----------------+
             |
             v
       RUNNING PROCESS
```

The precise implementation varies by compiler and platform. Some compilation stages can be combined, and object files can contain machine code, metadata, and unresolved references.

### Example

Source code:

```c
int main(void)
{
    int a = 10;
    int b = 20;

    return a + b;
}
```

The compiler translates this program into machine instructions appropriate for the target architecture.

Conceptually, those instructions must perform operations equivalent to:

1. Establish the function's execution state.
2. Represent or obtain the values `10` and `20`.
3. Add the values.
4. Return the result.

The exact instructions and storage locations depend on the compiler, optimization settings, calling convention, and processor architecture.

**Important:** The executable does not necessarily contain a direct, recognizable copy of every original source-code statement. Optimization may remove variables, combine operations, inline functions, or replace calculations with constants.

## 5. Process Memory Layout

When an executable runs, the operating system creates a process and establishes a virtual address space for it.

A process commonly has memory regions associated with executable instructions, initialized global data, uninitialized global data, dynamically allocated memory, and function execution.

### Graphical memory map

The following diagram is conceptual. It is not to scale, and actual layouts differ between operating systems and architectures.

```text
        PROCESS VIRTUAL ADDRESS SPACE

        Higher virtual addresses
        +-----------------------------+
        |                             |
        |            STACK            |
        |                             |
        | Local variables, function   |
        | call state, return addresses|
        |                             |
        +-----------------------------+
        |                             |
        |             HEAP            |
        |                             |
        | Dynamically allocated memory|
        | malloc(), calloc(), realloc |
        |                             |
        +-----------------------------+
        |                             |
        |      MEMORY MAPPINGS        |
        | Shared libraries, mapped    |
        | files, other mappings       |
        |                             |
        +-----------------------------+
        |                             |
        |             BSS             |
        |                             |
        | Zero-initialized static and |
        | global objects              |
        |                             |
        +-----------------------------+
        |                             |
        |       DATA SEGMENT          |
        |                             |
        | Initialized static and      |
        | global objects              |
        |                             |
        +-----------------------------+
        |                             |
        |       TEXT / CODE           |
        |                             |
        | Executable machine          |
        | instructions                |
        |                             |
        +-----------------------------+

        Lower virtual addresses
```

The diagram illustrates a common conceptual organization, not a universal physical or virtual layout. Some regions may be absent, separated, rearranged, or mapped differently.

### 5.1 Text or code segment

The code segment contains executable machine instructions associated with the program.

For example:

```c
int add(int a, int b)
{
    return a + b;
}
```

The compiled implementation of `add` consists of machine instructions. These instructions are typically placed in an executable code section and mapped into the process's address space.

The original source code is not ordinarily stored there as readable C statements.

### 5.2 Data segment

The initialized data region contains objects with static storage duration that have explicit initial values requiring initialized storage.

Example:

```c
int global_count = 100;
```

This global variable has static storage duration. Its value is initialized before program execution reaches `main`.

### 5.3 BSS segment

The BSS region commonly holds zero-initialized or otherwise implicitly initialized global and static objects.

Example:

```c
int global_counter;
```

At program startup, `global_counter` is initialized to zero because it has static storage duration.

BSS is a conventional executable and memory-layout term rather than a separate storage category defined by the C language.

### 5.4 Heap

The heap is commonly used for dynamically allocated memory.

Example:

```c
int *numbers = malloc(5 * sizeof(int));
```

If allocation succeeds, `malloc` returns a pointer to a block large enough for five `int` objects.

The allocated memory remains available until it is released or the program terminates.

The pointer variable `numbers` itself has automatic storage duration if declared inside an ordinary function block. The allocated block has a separate lifetime managed through the allocation functions.

### 5.5 Stack

The stack is commonly used to manage function calls and automatic storage.

Example:

```c
void function(void)
{
    int local_value = 10;
}
```

In typical implementations, `local_value` is stored in a stack frame or held in a register. The C standard does not require every automatic variable to occupy a physical stack location.

When the function returns, its automatic objects cease to exist.

## 6. How Variables Occupy Memory

A C variable is an object associated with a type, a value, and a lifetime.

Its representation depends on the type and the implementation.

Consider:

```c
int age = 20;
char grade = 'A';
double temperature = 36.5;
```

On a common platform where `int` occupies four bytes, `char` occupies one byte, and `double` occupies eight bytes, the objects would require the following storage:

| Variable | Type | Typical size |
|---|---|---:|
| `age` | `int` | 4 bytes |
| `grade` | `char` | 1 byte |
| `temperature` | `double` | 8 bytes |

These are typical sizes, not universal guarantees. Use `sizeof` to determine the actual size of a type on your system.

### Graphical representation

Imagine the variables occupy separate memory locations:

```text
       MEMORY ADDRESSES
       (Illustrative)

       +----------------------+
0x1000 | age = 20             |
       | 4 bytes              |
       +----------------------+
0x1004 | grade = 'A'          |
       | 1 byte               |
       +----------------------+
       | Padding or other     |
       | objects may follow   |
       +----------------------+
0x1008 | temperature = 36.5   |
       | 8 bytes              |
       +----------------------+
```

This diagram illustrates possible addresses and sizes only. Actual addresses, order, padding, and storage locations depend on the implementation.

The compiler can reorder or eliminate storage for objects when the observable behavior of the program remains consistent with the C language rules.

## 7. Understanding Memory Addresses

Every object stored in addressable memory has a location that can be identified through an address.

The address-of operator `&` obtains the address of an object.

Example:

```c
#include <stdio.h>

int main(void)
{
    int number = 42;

    printf("Value: %d\n", number);
    printf("Address: %p\n", (void *)&number);

    return 0;
}
```

Possible output:

```text
Value: 42
Address: 0x7ffd1234abcd
```

The address shown is illustrative. Actual addresses vary between executions and systems.

### Graphical representation

```text
         VARIABLE

       int number = 42;

       +------------------+
       |                  |
       |        42        |
       |                  |
       +------------------+
                ^
                |
                |
          Memory address
          0x7ffd1234abcd
```

The variable stores a value, while its address identifies where the object is located in the process's address space.

An address is not the same as the value stored at that address.

## 8. Pointers and Memory

A pointer is an object whose value identifies another object or function, or represents a permitted special pointer value such as a null pointer.

Example:

```c
int number = 42;
int *pointer = &number;
```

Here:

- `number` stores the integer value `42`.
- `&number` evaluates to the address of `number`.
- `pointer` stores that address.
- `*pointer` accesses the object designated by the pointer.

### Graphical representation

```text
       VARIABLE number
       +----------------+
       |       42       |
       +----------------+
                ^
                |
                | Address of number
                |
       VARIABLE pointer
       +----------------+
       | 0x1000         |
       +----------------+

       *pointer gives 42
```

In this conceptual example, `0x1000` represents the address of `number`.

The actual address is implementation-dependent.

### Complete example

```c
#include <stdio.h>

int main(void)
{
    int number = 42;
    int *pointer = &number;

    printf("number = %d\n", number);
    printf("address of number = %p\n", (void *)&number);
    printf("pointer = %p\n", (void *)pointer);
    printf("*pointer = %d\n", *pointer);

    return 0;
}
```

Because `pointer` points to `number`, dereferencing it accesses the same integer object.

The pointer does not automatically contain a copy of the integer `42`; it contains the address used to locate that integer.

## 9. Arrays and Contiguous Memory

An array stores its elements contiguously.

Example:

```c
int numbers[4] = {10, 20, 30, 40};
```

If an `int` occupies four bytes, the elements occupy four consecutive four-byte regions.

### Graphical representation

```text
       ARRAY: numbers[4]

       +----------+----------+----------+----------+
       |    10    |    20    |    30    |    40    |
       +----------+----------+----------+----------+
           4 B        4 B        4 B        4 B

       Element:      0          1          2          3
       Address:    0x1000     0x1004     0x1008     0x100C
```

The addresses are illustrative and assume four-byte integers.

The address of an array element is determined by its position and the size of the element type.

Conceptually:

\[
\operatorname{address}(a[i])
=
\operatorname{base}(a)+i\cdot \operatorname{sizeof}(a[0])
\]

This expression describes the usual address calculation within a valid array.

C pointer arithmetic automatically accounts for the size of the pointed-to type.

For example:

```c
int *pointer = numbers;

printf("%d\n", *pointer);
printf("%d\n", *(pointer + 1));
```

The first statement prints `10`, and the second prints `20`.

`pointer + 1` advances by one `int`, not by one byte.

## 10. Strings and Null Terminators

In C, a string is commonly represented as an array of characters terminated by a null character, `'\0'`.

Example:

```c
char word[] = "CAT";
```

The array contains four characters, including the null terminator.

### Graphical representation

```text
          char word[] = "CAT";

       +------+------+------+------+
       | 'C'  | 'A'  | 'T'  | '\0' |
       +------+------+------+------+
          1      1      1      1
          byte   byte   byte   byte

       Total size: 4 bytes
       on a system with 8-bit bytes
```

The null terminator marks the end of the string for functions that expect null-terminated strings.

Without it, functions such as `printf("%s", word)` may continue reading beyond the intended character sequence, potentially causing undefined behavior.

## 11. Stack vs. Heap

The stack and heap are commonly used for different kinds of storage.

| Property | Stack | Heap |
|---|---|---|
| Typical purpose | Function execution and automatic storage | Dynamic allocation |
| Allocation | Commonly managed by function entry and exit | Requested through allocation functions |
| Lifetime | Usually tied to the enclosing block or function | Until explicitly deallocated or the program terminates |
| Typical operations | Declare local variables and call functions | `malloc`, `calloc`, `realloc`, `free` |
| Common risk | Stack overflow or returning invalid pointers to local objects | Memory leaks, use-after-free, invalid access |

The C language specifies object lifetimes and allocation behavior, but does not require implementations to use a stack and heap with any particular physical arrangement.

### Example: Automatic storage

```c
void example(void)
{
    int local = 10;
}
```

The object `local` has automatic storage duration. It ceases to exist when its enclosing block exits.

### Example: Dynamic allocation

```c
#include <stdlib.h>

int main(void)
{
    int *number = malloc(sizeof *number);

    if (number == NULL)
    {
        return 1;
    }

    *number = 42;

    free(number);
    number = NULL;

    return 0;
}
```

The allocated object remains alive until it is released with `free`.

Setting the pointer to `NULL` afterward is not mandatory, but it prevents that particular pointer variable from retaining the old address.

Other copies of the pointer, if any, would not be cleared automatically.

### Graphical comparison

```text
                 PROCESS MEMORY

       STACK                         HEAP
       +------------------+          +------------------+
       | number pointer   | -------> | Dynamically      |
       |                  |          | allocated int    |
       +------------------+          +------------------+
                                           |
                                           v
                                         Value 42
```

In this conceptual example, the pointer variable is separate from the allocated integer object.

## 12. Endianness: How Multi-Byte Values Are Stored

Endianness determines the order in which bytes of a multi-byte scalar value are arranged in memory.

Two common conventions are:

- **Little-endian:** the least significant byte is stored at the lowest address.
- **Big-endian:** the most significant byte is stored at the lowest address.

Consider the hexadecimal integer:

```text
0x12345678
```

Assume the integer is represented using four bytes.

### Little-endian

```text
       Increasing addresses ----->

       +------+------+------+------+
       | 0x78 | 0x56 | 0x34 | 0x12 |
       +------+------+------+------+
       Lowest address      Highest address
```

### Big-endian

```text
       Increasing addresses ----->

       +------+------+------+------+
       | 0x12 | 0x34 | 0x56 | 0x78 |
       +------+------+------+------+
       Lowest address      Highest address
```

The numerical value is the same. Only the byte ordering differs.

Endianness matters when working with binary file formats, network protocols, hardware interfaces, and low-level systems programming.

It does not mean that the bits inside each byte are ordinarily reversed.

## 13. Inspecting Memory with C

C provides the `sizeof` operator to determine the size of an object or type in bytes.

The following program demonstrates sizes, addresses, and a byte-by-byte inspection of an integer.

```c
#include <stdio.h>

int main(void)
{
    int number = 305419896;  // 0x12345678

    printf("Value: %d\n", number);
    printf("Size: %zu bytes\n", sizeof number);
    printf("Address: %p\n", (void *)&number);

    unsigned char *bytes = (unsigned char *)&number;

    for (size_t i = 0; i < sizeof number; i++)
    {
        printf("Byte %zu: 0x%02X\n", i, bytes[i]);
    }

    return 0;
}
```

The program accesses the object representation through an `unsigned char` pointer, which is permitted by the C language.

On a typical system with four-byte integers, the bytes will commonly appear as follows.

Little-endian output:

```text
Byte 0: 0x78
Byte 1: 0x56
Byte 2: 0x34
Byte 3: 0x12
```

Big-endian output:

```text
Byte 0: 0x12
Byte 1: 0x34
Byte 2: 0x56
Byte 3: 0x78
```

The actual results depend on the implementation, including the size and representation of `int` and the system's byte order.

The program does not assume that every C implementation uses four-byte integers.

## 14. Observing Stack and Heap Addresses

The following program compares the addresses of a local variable and a dynamically allocated object.

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int local_number = 10;

    int *dynamic_number = malloc(sizeof *dynamic_number);

    if (dynamic_number == NULL)
    {
        fprintf(stderr, "Memory allocation failed.\n");
        return 1;
    }

    *dynamic_number = 20;

    printf("Local value: %d\n", local_number);
    printf("Local address: %p\n", (void *)&local_number);

    printf("Dynamic value: %d\n", *dynamic_number);
    printf("Dynamic address: %p\n", (void *)dynamic_number);

    free(dynamic_number);

    return 0;
}
```

The program prints the values and addresses of the two objects.

The local object typically uses automatic storage, while the allocated object has allocated storage duration.

The addresses alone do not prove which region an object occupies on every platform. They are observations of one execution, not universal guarantees.

## 15. Common Memory Errors in C

Understanding memory is necessary for writing reliable C programs.

### 15.1 Dereferencing a null pointer

Incorrect:

```c
int *pointer = NULL;

printf("%d\n", *pointer);
```

Dereferencing a null pointer has undefined behavior.

A pointer must refer to a valid object before it is dereferenced.

### 15.2 Accessing an array out of bounds

Incorrect:

```c
int numbers[3] = {10, 20, 30};

printf("%d\n", numbers[3]);
```

The valid indices are `0`, `1`, and `2`.

Accessing `numbers[3]` is outside the array bounds and produces undefined behavior.

### 15.3 Using memory after freeing it

Incorrect:

```c
int *pointer = malloc(sizeof *pointer);

if (pointer != NULL)
{
    *pointer = 42;

    free(pointer);

    printf("%d\n", *pointer);
}
```

After `free(pointer)`, the allocated object no longer exists. Dereferencing the pointer is invalid.

### 15.4 Returning a pointer to a local variable

Incorrect:

```c
int *get_number(void)
{
    int number = 42;

    return &number;
}
```

The local object ceases to exist when the function returns. The returned pointer does not point to a valid object afterward.

### 15.5 Forgetting to release allocated memory

Example:

```c
int *pointer = malloc(100 * sizeof *pointer);
```

If allocation succeeds and the program no longer needs the allocated block, it should release the memory with `free(pointer)`.

Failing to release memory that is no longer needed can cause a memory leak during program execution.

## 16. Summary

The main concepts to remember are:

1. A bit is a binary digit, and a modern general-purpose system commonly uses eight-bit bytes.
2. C source code is compiled into machine instructions before execution.
3. Executable instructions and program data are represented in the process's virtual address space.
4. Variables have types, storage durations, and object representations.
5. Pointers hold addresses; dereferencing a valid pointer accesses the referenced object.
6. Arrays store their elements contiguously.
7. Strings in C are commonly character arrays terminated by `'\0'`.
8. The stack and heap describe common implementation strategies, not mandatory C language memory regions.
9. Endianness determines how the bytes of multi-byte values are ordered in memory.
10. Correct memory management is essential to prevent undefined behavior, invalid access, and resource leaks.

## References

- [ISO C Working Group — C language standards and public committee drafts](https://www.open-std.org/jtc1/sc22/wg14/)
- [GNU C Language Manual](https://www.gnu.org/software/c-intro-and-ref/manual/html_node/)
- [GNU Compiler Collection documentation](https://gcc.gnu.org/onlinedocs/)
- [GNU Debugger documentation](https://sourceware.org/gdb/documentation/)
- [Linux manual pages — `malloc(3)`](https://man7.org/linux/man-pages/man3/malloc.3.html)
- [Linux manual pages — `proc(5)`](https://man7.org/linux/man-pages/man5/proc.5.html)
