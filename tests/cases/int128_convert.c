#include <stdio.h>
int main(void) {
    __int128 v = (__int128)1 << 100;
    __int128 n = -(v);
    printf("%d\n", (int)(bool)v);
    printf("%d\n", (int)(bool)(__int128)0);
    printf("%d\n", (int)(bool)n);
    printf("%d\n", (int)(char)(__int128)0x141);
    printf("%d\n", (int)(unsigned)(__int128)-1);
    printf("%lld\n", (long long)(__int128)-1234567890123LL);
    printf("%u\n", (unsigned)(__int128)-5);
    __int128 fromb = (_Bool)1;
    printf("%llu:%llu\n", (unsigned long long)fromb, (unsigned long long)(fromb >> 64));
    float f = (float)((__int128)1 << 70);
    double d = (double)n;
    long double ld = (long double)((__int128)1 << 100);
    printf("%.6e %.6e %.6Le\n", (double)f, d, ld);
    __int128 fromf = (__int128)1.5e20;
    printf("%llu:%llu\n", (unsigned long long)fromf, (unsigned long long)(fromf >> 64));
    __int128 fromd = (__int128)-2.9;      /* 0 方向丸め */
    printf("%lld\n", (long long)fromd);
    unsigned __int128 ufrom = (unsigned __int128)1.8e19;
    printf("%llu:%llu\n", (unsigned long long)ufrom, (unsigned long long)(ufrom >> 64));
    return 0;
}
