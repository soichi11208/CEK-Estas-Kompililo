#include <stdio.h>
#include <stddef.h>
#include <wchar.h>
int main(void) {
    const wchar_t *w = L"hello";
    printf("len=%zu\n", wcslen(w));
    printf("%ls!\n", w);
    wchar_t buf[8];
    buf[0] = L'h'; buf[1] = L'i'; buf[2] = 0;
    printf("buf=%ls len=%d\n", buf, (int)wcslen(buf));
    printf("sz=%zu %zu\n", sizeof(L"abc"), sizeof(buf));
    const wchar_t *jp = L"日本語";
    printf("jp_len=%d first=%x\n", (int)wcslen(jp), (unsigned)jp[0]);
    wchar_t cp[4] = L"ab";
    printf("cp=%ls %d %d\n", cp, (int)cp[0], (int)cp[2]);
    return 0;
}
