// Design and Code individual programming code with all possible tokens in programming language.

#include <stdio.h>

void process() {
    int x = 5;
    float y = 3.14;
    char grade = 'A';
    char name[] = "Student";

    if (x == 5 && y <= 4.0) {
        x++;
    } else {
        x--;
    }

    for (int i = 0; i < 10; i++) {
        x = x + i * 2;
    }

    while (x > 0 || y != 0.0) {
        x = x / 2;
        break;
    }

    do {
        y = y - 1.0;
    } while (y >= 1.0);

    return;
}

int main() {
    process();
    return 0;
}
