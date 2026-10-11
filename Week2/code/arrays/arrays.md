# Arrays in Memory in C

## 1. What Is an Array?

An **array** is a collection of elements of the same type stored in contiguous memory locations.

In C, an array allows you to store multiple values under a single identifier and access each value using an index.

For example:

```c
int numbers[5] = {10, 20, 30, 40, 50};
```

This creates an array named `numbers` containing five integers.

Instead of declaring five separate variables, you can store and access all five values through one array.

## 2. How an Array Is Stored in Memory

Consider the following array:

```c
int numbers[5] = {10, 20, 30, 40, 50};
```

Assume that `sizeof(int)` is 4 bytes.

Each element occupies four bytes, and the elements are stored consecutively.

### Graphical representation

```text
Array: numbers[5]

Memory addresses increase from left to right.

        numbers
           |
           v
    +----------+----------+----------+----------+----------+
    |    10    |    20    |    30    |    40    |    50    |
    +----------+----------+----------+----------+----------+
       4 bytes    4 bytes    4 bytes    4 bytes    4 bytes

Index:    [0]       [1]       [2]       [3]       [4]

Address: 1000      1004      1008      1012      1016
         (Illustrative addresses)
```

Because each integer occupies four bytes, the address of each successive element increases by four bytes.

The total size of the array is:

\[
\text{Array size} = \text{Number of elements} \times \text{Size of each element}
\]

Therefore:

\[
5 \times 4 = 20 \text{ bytes}
\]

On a system where `sizeof(int) == 4`, the array occupies 20 bytes.

## 3. Array Indexing

C arrays use **zero-based indexing**, meaning that the first element has index `0`.

For an array with five elements, the valid indices are:

```text
Index:    0    1    2    3    4
Value:   10   20   30   40   50
```

Example:

```c
#include <stdio.h>

int main(void)
{
    int numbers[5] = {10, 20, 30, 40, 50};

    printf("%d\n", numbers[0]);
    printf("%d\n", numbers[2]);
    printf("%d\n", numbers[4]);

    return 0;
}
```

Output:

```text
10
30
50
```

The expression `numbers[i]` accesses the element at index `i`.

Conceptually, the address of an element is calculated as:

\[
\operatorname{address}(numbers[i])
=
\operatorname{base}(numbers)+i\cdot \operatorname{sizeof}(int)
\]

For example, if the base address is `1000` and an integer occupies four bytes:

```text
numbers[0] -> 1000 + (0 * 4) = 1000
numbers[1] -> 1000 + (1 * 4) = 1004
numbers[2] -> 1000 + (2 * 4) = 1008
numbers[3] -> 1000 + (3 * 4) = 1012
numbers[4] -> 1000 + (4 * 4) = 1016
```

These addresses are illustrative.

## 4. Arrays and Memory Addresses

The name of an array is often converted to a pointer to its first element when used in an expression.

For example:

```c
int numbers[3] = {10, 20, 30};

printf("%p\n", (void *)numbers);
printf("%p\n", (void *)&numbers[0]);
```

These expressions print the same address for a valid array.

The expression `numbers` usually converts to a pointer to `numbers[0]`, whereas `&numbers[0]` explicitly obtains the address of the first element.

There is an important distinction:

- `numbers` usually converts to a pointer to the first element.
- `&numbers[0]` is the address of the first element.
- `&numbers` is a pointer to the entire array.

The last two addresses have the same numerical starting address, but their pointer types differ.

## 5. Pointer Arithmetic

Because array elements are contiguous, C allows pointer arithmetic to move between elements.

Example:

```c
#include <stdio.h>

int main(void)
{
    int numbers[3] = {10, 20, 30};

    int *pointer = numbers;

    printf("%d\n", *pointer);
    printf("%d\n", *(pointer + 1));
    printf("%d\n", *(pointer + 2));

    return 0;
}
```

Output:

```text
10
20
30
```

### Graphical representation

```text
       pointer
          |
          v
    +----------+----------+----------+
    |    10    |    20    |    30    |
    +----------+----------+----------+
          ^          ^          ^
          |          |          |
     pointer    pointer + 1  pointer + 2
```

Pointer arithmetic advances by the size of the pointed-to type.

For an `int *`, adding one advances by `sizeof(int)` bytes, not by one byte.

The expressions:

```c
numbers[1]
*(numbers + 1)
```

are equivalent for this array.

## 6. Arrays of Different Types

The amount of memory required by an array depends on the number of elements and the size of each element.

| Declaration | Number of elements | Total size |
|---|---:|---:|
| `char letters[5]` | 5 | `5 * sizeof(char)` |
| `int numbers[5]` | 5 | `5 * sizeof(int)` |
| `double values[5]` | 5 | `5 * sizeof(double)` |

On a typical system with eight-bit bytes, four-byte integers, and eight-byte doubles:

```text
char letters[5]
+---+---+---+---+---+
| A | B | C | D | E |
+---+---+---+---+---+
      5 bytes

int numbers[5]
+----+----+----+----+----+
| 10 | 20 | 30 | 40 | 50 |
+----+----+----+----+----+
          20 bytes

double values[5]
+--------+--------+--------+--------+--------+
|  1.0   |  2.0   |  3.0   |  4.0   |  5.0   |
+--------+--------+--------+--------+--------+
                  40 bytes
```

Use `sizeof` to determine the actual sizes on your system.

## 7. Two-Dimensional Arrays

A two-dimensional array is an array whose elements are themselves arrays.

For example:

```c
int matrix[2][3] = {
    {1, 2, 3},
    {4, 5, 6}
};
```

This array has two rows and three columns.

### Graphical representation

```text
             COLUMN
          0    1    2
       +----+----+----+
ROW  0 |  1 |  2 |  3 |
       +----+----+----+
ROW  1 |  4 |  5 |  6 |
       +----+----+----+
```

In C, the elements are stored in **row-major order**. The elements of the first row are followed by those of the second row.

### Memory layout

```text
matrix[2][3]

+----+----+----+----+----+----+
|  1 |  2 |  3 |  4 |  5 |  6 |
+----+----+----+----+----+----+
   First row        Second row
```

Assuming each integer occupies four bytes, the entire matrix occupies:

\[
2 \times 3 \times 4 = 24 \text{ bytes}
\]

The element `matrix[1][0]` contains `4`.

## 8. Important Rules

1. Array indices begin at zero.
2. Array elements occupy contiguous memory locations.
3. The elements of an array have the same type.
4. The array size determines the number of elements it can hold.
5. C does not automatically check array bounds.
6. Accessing an element outside the array bounds results in undefined behavior.
7. Pointer arithmetic advances in units of the pointed-to type.
8. Multidimensional arrays are stored in row-major order in C.

## 9. Practical Example

The following program prints the values, indices, and addresses of an array's elements.

```c
#include <stdio.h>

int main(void)
{
    int numbers[] = {10, 20, 30, 40, 50};

    size_t length = sizeof(numbers) / sizeof(numbers[0]);

    printf("Array size: %zu bytes\n", sizeof(numbers));
    printf("Number of elements: %zu\n\n", length);

    for (size_t i = 0; i < length; i++)
    {
        printf(
            "Index: %zu | Value: %d | Address: %p\n",
            i,
            numbers[i],
            (void *)&numbers[i]
        );
    }

    return 0;
}
```

Compile and run:

```bash
gcc -Wall -Wextra -std=c11 arrays.c -o arrays
./arrays
```

On Windows, run `arrays.exe` instead.

The addresses printed by the program will depend on the execution environment. If `sizeof(int) == 4`, consecutive element addresses will normally differ by four bytes.

## 10. Conclusion

An array in C stores multiple elements of the same type in contiguous memory. Indexing selects an element, while pointer arithmetic provides another way to access those elements.

Understanding the relationship between array indices, element sizes, and memory addresses is fundamental to understanding pointers, strings, multidimensional arrays, and efficient memory access in C.