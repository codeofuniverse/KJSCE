#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <fcntl.h>

int main() {
    pid_t pid;
    int fd;
    char buffer[100];
    int bytesRead;


    pid = fork();

    if (pid < 0) {

        perror("Fork failed");
        return 1;
    }

    else if (pid == 0) {

        printf("\n--- Child Process ---\n");
        printf("Return value of fork(): %d\n", pid);
        printf("Child PID: %d\n", getpid());
        printf("Parent PID: %d\n", getppid());


        fd = open("sample.txt", O_RDONLY);

        if (fd < 0) {
            perror("File open failed");
            return 1;
        }


        bytesRead = read(fd, buffer, sizeof(buffer) - 1);
        buffer[bytesRead] = '\0';

        printf("\nFile Contents:\n%s\n", buffer);

        close(fd);
    }

    else {

        printf("\n--- Parent Process ---\n");
        printf("Return value of fork(): %d\n", pid);
        printf("Parent PID: %d\n", getpid());
        printf("Parent's Parent PID: %d\n", getppid());

        wait(NULL); 
    }

    return 0;
}

