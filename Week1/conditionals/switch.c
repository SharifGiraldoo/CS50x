#include <cs50.h>
#include <stdio.h>


int main(void)
{
    int x = get_int("Input x value: ");

    switch(x)
    {
        case 1:
            printf("One\n");
            break;
        case 2:
            printf("Two\n");
        case 3:
            printf("Three");
        default:
            printf("Sorry!!!\n");

    }
}