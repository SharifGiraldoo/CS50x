#include <cs50.h>
#include <stdio.h>

void print_row(int bricks);

int main(void) {

int height;
  do {

    height = get_int("Height: ");

    for (int i = 0; i < height; i++) {
      print_row(i + 1);
    }
  }while(height < 0);
}

// Given a number of bricks, print that number of bricks
void print_row(int bricks) {
  for (int i = 0; i < bricks; i++) {
    printf("#");
  }
  printf("\n");
}