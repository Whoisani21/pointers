#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <errno.h>

int main(void) {
    char str[] = "Hello";
    char *ptr = &str[1]; 
    printf("Pointer's address: %p.\n", (void*)&ptr);
    printf("Pointer value: %p.\n", (void*)ptr);
    printf("Char value: %c.\n", *ptr);

    pid_t pid = fork();
    if (pid < 0) {
        perror("fork failed");
        return EXIT_FAILURE;
    }

    if (pid == 0) {
        puts("Executing child program.");
        execl("./child", "child", (char *)NULL);
        perror("execl failed");
        _exit(127);
    } else {
        printf("Parent PID: %d, waiting for child.\n", getpid());

        int status = 0;
        pid_t w = wait(&status);
        if (w == -1) {
            perror("wait failed");
            return EXIT_FAILURE;
        }

        if (WIFEXITED(status)) {
            int code = WEXITSTATUS(status);
            printf("Child exited normally with status %d.\n", code);
        } else if (WIFSIGNALED(status)) {
            printf("Child terminated by signal %d.\n", WTERMSIG(status));
        } else {
            printf("Child ended abnormally.\n");
        }

        *ptr = 'a'; 
        printf("Updated char via pointer: %c.\n", *ptr);
        printf("Updated string: %s\n", str);
    }

    return EXIT_SUCCESS;
}

