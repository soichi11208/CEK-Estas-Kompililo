#pragma once
/* minimal POSIX <signal.h> for cc23 */
#include <stddef.h>
#include <pthread.h>

/* glibc の内部定義で sigset_t を得る(独自定義との競合を避ける) */
#include <bits/types/__sigset_t.h>
typedef __sigset_t sigset_t;

/* glibc の <bits/sigthread.h> 相当(glibc の features.h が __USE_UNIX98 を立てないため直接宣言) */
int pthread_kill(unsigned long thread, int sig);
int pthread_sigmask(int how, const sigset_t* set, sigset_t* oldset);

typedef int sig_atomic_t;

struct sigaction {
    void (*sa_handler)(int);
    __sigset_t sa_mask;
    int sa_flags;
    void (*sa_restorer)(void);
};

/* Linux(x86-64) のシグナル番号 */
#define SIGHUP     1
#define SIGINT     2
#define SIGQUIT    3
#define SIGILL     4
#define SIGTRAP    5
#define SIGABRT    6
#define SIGBUS     7
#define SIGFPE     8
#define SIGKILL    9
#define SIGUSR1   10
#define SIGSEGV   11
#define SIGUSR2   12
#define SIGPIPE   13
#define SIGALRM   14
#define SIGTERM   15
#define SIGSTKFLT 16
#define SIGCHLD   17
#define SIGCONT   18
#define SIGSTOP   19
#define SIGTSTP   20
#define SIGTTIN   21
#define SIGTTOU   22
#define SIGURG    23
#define SIGXCPU   24
#define SIGXFSZ   25
#define SIGVTALRM 26
#define SIGPROF   27
#define SIGWINCH  28
#define SIGIO     29
#define SIGPWR    30
#define SIGSYS    31

#define SIG_DFL ((void (*)(int))0)
#define SIG_IGN ((void (*)(int))1)
#define SIG_ERR ((void (*)(int))-1)

#define NSIG 65

int raise(int sig);
int kill(int pid, int sig);
void (*signal(int sig, void (*handler)(int)))(int);
int sigemptyset(sigset_t* set);
int sigfillset(sigset_t* set);
int sigaddset(sigset_t* set, int signum);
int sigdelset(sigset_t* set, int signum);
int sigismember(const sigset_t* set, int signum);
int sigprocmask(int how, const sigset_t* set, sigset_t* oldset);
int sigaction(int sig, const struct sigaction* act, struct sigaction* oldact);
#define SIG_BLOCK 0
#define SIG_UNBLOCK 1
#define SIG_SETMASK 2
#define SIGRTMIN 32
#define SIGRTMAX 64
int sigpending(sigset_t* set);
int sigwait(const sigset_t* set, int* sig);
