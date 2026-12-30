#pragma once
/* C23/POSIX <unistd.h> — 基本システムコール */
#include <stddef.h>
typedef long off_t;

typedef long ssize_t;
typedef int pid_t;

int close(int fd);
ssize_t read(int fd, void* buf, size_t count);
ssize_t write(int fd, const void* buf, size_t count);
int isatty(int fd);
off_t lseek(int fd, off_t offset, int whence);
int unlink(const char* path);
int access(const char* path, int mode);
pid_t getpid(void);
pid_t fork(void);
unsigned int sleep(unsigned int seconds);
int execlp(const char* file, const char* arg0, ...);
void _exit(int status);
ssize_t readlink(const char* path, char* buf, size_t n);
int setenv(const char* name, const char* val, int overwrite);
int unsetenv(const char* name);
int execv(const char* file, char* const argv[]);
int execvp(const char* file, char* const argv[]);
int chdir(const char* path);
char* getcwd(char* buf, size_t size);
long sysconf(int name);

#define _SC_NPROCESSORS_ONLN 84
#define _SC_PHYS_PAGES 85
#define _SC_AVPHYS_PAGES 86
#define _SC_PAGESIZE 30
#define _SC_PAGE_SIZE _SC_PAGESIZE

#define STDIN_FILENO 0
#define STDOUT_FILENO 1
#define STDERR_FILENO 2

#define F_OK 0
#define X_OK 1
#define W_OK 2
#define R_OK 4

#define SEEK_SET 0
#define SEEK_CUR 1
#define SEEK_END 2
/* POSIX の追加宣言 */
unsigned int getuid(void);
unsigned int geteuid(void);
unsigned int getgid(void);
unsigned int getegid(void);
int access(const char* path, int mode);
int unlink(const char* path);
int rmdir(const char* path);
int ftruncate(int fd, off_t length);
ssize_t pread(int fd, void* buf, size_t count, off_t offset);
ssize_t pwrite(int fd, const void* buf, size_t count, off_t offset);
int fchown(int fd, unsigned int owner, unsigned int group);
int fsync(int fd);
int symlink(const char* target, const char* linkpath);
int gethostname(char* name, size_t len);
