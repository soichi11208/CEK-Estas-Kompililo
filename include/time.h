#pragma once
/* minimal <time.h> for cc23 */
#include <stddef.h>
typedef long time_t;
typedef long clock_t;
struct tm {
    int tm_sec;
    int tm_min;
    int tm_hour;
    int tm_mday;
    int tm_mon;
    int tm_year;
    int tm_wday;
    int tm_yday;
    int tm_isdst;
};
struct timespec { time_t tv_sec; long tv_nsec; };
typedef int clockid_t;
#define CLOCK_REALTIME 0
#define CLOCK_MONOTONIC 1
#define CLOCK_PROCESS_CPUTIME_ID 2
#define CLOCK_THREAD_CPUTIME_ID 3
#define CLOCKS_PER_SEC 1000000
#define TIME_UTC 1
int clock_gettime(clockid_t id, struct timespec* ts);
int clock_settime(clockid_t id, const struct timespec* ts);
int clock_getres(clockid_t id, struct timespec* ts);
int nanosleep(const struct timespec* req, struct timespec* rem);
time_t timegm(struct tm* tm);
#define NULL ((void*)0)
time_t time(time_t* t);
clock_t clock(void);
double difftime(time_t a, time_t b);
time_t mktime(struct tm* tm);
struct tm* localtime(const time_t* t);
struct tm* gmtime(const time_t* t);
char* asctime(const struct tm* tm);
char* ctime(const time_t* t);
size_t strftime(char* buf, size_t max, const char* fmt, const struct tm* tm);
int timespec_get(struct timespec* ts, int base);
struct tm* gmtime_r(const time_t* t, struct tm* out);
struct tm* localtime_r(const time_t* t, struct tm* out);

/* ---- C23 ---- */
#define TIME_MONOTONIC       2
#define TIME_ACTIVE          3
#define TIME_THREAD_ACTIVE   4
int timespec_getres(struct timespec* ts, int base);
void tzset(void);
