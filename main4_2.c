#include <stdio.h>
#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <string.h>

int main() {
    char *fifo = "myfifo";
    mkfifo(fifo, 0666);

    pid_t pid = fork();

    if (pid == 0) {
        char buffer[50];
        int fd = open(fifo, O_RDONLY);
        read(fd, buffer, sizeof(buffer));
        printf("Child got: %s\n", buffer);
        close(fd);
    } else {
        int fd = open(fifo, O_WRONLY);
        char msg[] = "Hello via FIFO";
        write(fd, msg, strlen(msg)+1);
        close(fd);
    }
    unlink(fifo);
    return 0;
}
