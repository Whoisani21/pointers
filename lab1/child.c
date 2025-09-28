#include <stdio.h>
#include <stdlib.h>

void triple(int *arr, int size) {
    for (int i = 0; i < size; i++) {
        *(arr + i) *= 3; 
    }
}

int main(void) {
    int a[100];

    for (int i = 0; i < 100; i++) {
        *(a + i) = i;
    }

    triple(a, 100);

    printf("First 5: ");
    for (int i = 0; i < 5; i++) {
        printf("%d%s", *(a + i), (i < 4 ? " " : ""));
    }
    printf("\n");

    printf("Last 5: ");
    for (int i = 95; i < 100; i++) {
        printf("%d%s", *(a + i), (i < 99 ? " " : ""));
    }
    printf("\n");

    return 0;
}

