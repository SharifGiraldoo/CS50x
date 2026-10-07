#include <cs50.h>
#include <stdio.h>

int get_n(void);


int main(void)
{

    int n = get_n();
    do
    {
        for(int i = 0; i < n ; i++)
        {
            printf("#\n");
        }
    }while(n < 0);
}

int get_n(void)
{
    int n = get_int("Input n value: ");
    return n;
}