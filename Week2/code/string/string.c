#include <stdio.h>
#include <cs50.h>


int main(void)
{
    /*
    string s = "HI !";
    printf("%s", s);
    */

    /*
    string s =  "HI!";
    string t = "BYE!";
    printf("%c%c%c", s[0], s[1], s[2]);
    printf("%c%c%c", t[0], t[1], t[2]);

    */

    string words[2];

    words[0] = "HI!";
    words[1] = "BYE!";

    printf("%s\n", words[0]);
    printf("%s\n", words[1]);
    printf("%c%c%c\n", words[0][0], words[0][1], words[0][2]);
    printf("%c%c%c%c\n", words[1][0], words[1][1], words[1][2], words[1][3]);

    
}