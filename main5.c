#include <stdio.h>

struct process {
    int pid, at, bt, wt, tat, done;
};

int main() {
    int n, i, j, time = 0, completed = 0, min_bt, index;
    printf("Enter number of processes: ");
    scanf("%d", &n);
    struct process p[n];

    for (i = 0; i < n; i++) {
        printf("PID Arrival Burst: ");
        scanf("%d %d %d", &p[i].pid, &p[i].at, &p[i].bt);
        p[i].done = 0;
    }

    printf("\nFCFS Scheduling:\n");
    time = 0;
    for (i = 0; i < n; i++) {
        if (time < p[i].at) time = p[i].at;
        p[i].wt = time - p[i].at;
        p[i].tat = p[i].wt + p[i].bt;
        time += p[i].bt;
        printf("P%d WT=%d TAT=%d\n", p[i].pid, p[i].wt, p[i].tat);
    }

    printf("\nSPN Scheduling:\n");
    time = 0; completed = 0;
    while (completed < n) {
        min_bt = 9999; index = -1;
        for (i = 0; i < n; i++) {
            if (p[i].at <= time && p[i].done == 0 && p[i].bt < min_bt) {
                min_bt = p[i].bt;
                index = i;
            }
        }
        if (index == -1) { time++; continue; }
        p[index].wt = time - p[index].at;
        time += p[index].bt;
        p[index].tat = p[index].wt + p[index].bt;
        p[index].done = 1;
        completed++;
        printf("P%d WT=%d TAT=%d\n", p[index].pid, p[index].wt, p[index].tat);
    }

    return 0;
}
