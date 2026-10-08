#include <cs50.h>
#include <stdio.h>


int main(void)
{
    string name = get_string("What''s your name: ");
    int age = get_int("What's your age: ");
    string phone = get_string("Phone Number: ");
    string location = get_string("Location: ");


    printf("New contact: %s, %i, lives in %s and can be reached at %s \n", name, age, location, phone);

    return 0; 

}