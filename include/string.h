#pragma once
/* minimal standard <string.h> for cc23 */
#include <stddef.h>
size_t strlen(const char* s);
char* strcpy(char* dst, const char* src);
char* strncpy(char* dst, const char* src, size_t n);
char* strcat(char* dst, const char* src);
size_t strnlen(const char* s, size_t max);
int strcmp(const char* a, const char* b);
int strncmp(const char* a, const char* b, size_t n);
int memcmp(const void* a, const void* b, size_t n);
void* memcpy(void* dst, const void* src, size_t n);
void* memmove(void* dst, const void* src, size_t n);
void* memset(void* dst, int c, size_t n);
void* memchr(const void* s, int c, size_t n);
char* strchr(const char* s, int c);
char* strrchr(const char* s, int c);
char* strdup(const char* s);
char* strndup(const char* s, size_t n);
char* strerror(int errnum);
size_t strlcpy(char* dst, const char* src, size_t n);
size_t strlcat(char* dst, const char* src, size_t n);
char* strstr(const char* haystack, const char* needle);
size_t strcspn(const char* s, const char* reject);
size_t strspn(const char* s, const char* accept);
char* strpbrk(const char* s, const char* accept);
char* strtok(char* s, const char* delim);
char* strncat(char* dst, const char* src, size_t n);

/* ---- C11/C23 追加分 ---- */
int strcoll(const char* a, const char* b);
size_t strxfrm(char* dst, const char* src, size_t n);
char* strtok_r(char* s, const char* delim, char** saveptr);
void* memccpy(void* dst, const void* src, int c, size_t n);
/* C23: 最適化で消されないゼロ埋め */
void* memset_explicit(void* dst, int c, size_t n);
