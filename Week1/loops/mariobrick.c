#include <stdio.h>
#include <cs50.h>

int get_n(void);


int main(void)
{
    int n;

    do
    {
        int n = get_n();
        for(int i = 0; i < n; i++)
        {
           
            for(int j = 0; j < n; j++)
            {
                printf("#");
            }
            printf("\n");
        }
    }while(n < 0);

}


int get_n(void)
{
    int n;
    do
    {
        int n = get_int("Input n value: ");
        return n;
    }while(n < 0);
}

