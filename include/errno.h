#pragma once
/* minimal standard <errno.h> for cc23 */
extern int *__errno_location(void);
#define errno (*__errno_location())
#define ENOENT 2
#define EINTR 4
#define EIO 5
#define EBADF 9
#define ENODEV 19
#define EAGAIN 11
#define ENOMEM 12
#define EACCES 13
#define EEXIST 17
#define EROFS 30
#define EISDIR 21
#define ENOTDIR 20
#define ELOOP 40
#define EFBIG 27
#define ENOSPC 28
#define ENOSYS 38
#define EINVAL 22
#define EDOM 33
#define ERANGE 34
