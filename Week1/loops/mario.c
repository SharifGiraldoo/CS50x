#include <stdio.h>
#include <cs50.h>


int get_n(void);

int main(void)
{

    int n = get_n();

    for(int i = 0; i < n; i++)
    {
        printf("?" );
    }
    printf("\n");

}

int get_n(void)
{
    int n = get_int("Input n value: ");
    return n;
}