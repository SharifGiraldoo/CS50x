#include <cs50.h>
#include <stdio.h>


int main(void){

    long dollars = 1;

    while(true)
    {
        char c = get_char("Here's $ %i. Double it and give to the next person? ", dollars);
        if(c == 'y' || c == 'Y')
        {
            dollars *= 2;
        }
        else
        {
            break;
        }
    }

}