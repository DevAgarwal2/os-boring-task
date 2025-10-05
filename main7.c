#include <stdio.h>

int main() {
    int nb, np;
    printf("Enter number of blocks: ");
    scanf("%d", &nb);
    int block[nb];
    for (int i = 0; i < nb; i++) scanf("%d", &block[i]);

    printf("Enter number of processes: ");
    scanf("%d", &np);
    int process[np];
    for (int i = 0; i < np; i++) scanf("%d", &process[i]);

    int alloc[np];
    for (int i = 0; i < np; i++) alloc[i] = -1;

    for (int i = 0; i < np; i++) {
        for (int j = 0; j < nb; j++) {
            if (block[j] >= process[i]) {
                alloc[i] = j;
                block[j] -= process[i];
                break;
            }
        }
    }

    printf("\nProcess No.\tProcess Size\tBlock No.\n");
    for (int i = 0; i < np; i++) {
        if (alloc[i] != -1)
            printf("%d\t\t%d\t\t%d\n", i + 1, process[i], alloc[i] + 1);
        else
            printf("%d\t\t%d\t\tNot Allocated\n", i + 1, process[i]);
    }

    return 0;
}
