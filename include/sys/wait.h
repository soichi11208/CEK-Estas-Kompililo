#pragma once
/* POSIX <sys/wait.h> */
typedef int pid_t;

pid_t wait(int* status);
pid_t waitpid(pid_t pid, int* status, int options);

#define WIFEXITED(s)   (((s) & 0x7f) == 0)
#define WEXITSTATUS(s) (((s) >> 8) & 0xff)
#define WIFSIGNALED(s) ((((s) & 0x7f) != 0) && (((s) & 0x7f) < 0x7f))
#define WTERMSIG(s)    ((s) & 0x7f)
#define WNOHANG 1
