#include <stdarg.h>
#include <stdio.h>
#include <wchar.h>

static int scan_args(const char *input, const char *format, ...) {
    va_list arguments;
    va_start(arguments, format);
    int result = vsscanf(input, format, arguments);
    va_end(arguments);
    return result;
}

int main(void) {
    int direct = 0, via_list = 0, wide = 0, from_stream = 0;
    char tail = 0;
    if (sscanf("-0B101010x", "%i%c", &direct, &tail) != 2 || direct != -42 || tail != 'x')
        return 1;
    if (scan_args("+0b101010", "%i", &via_list) != 1 || via_list != 42)
        return 2;
    if (swscanf(L"0B00101010", L"%i", &wide) != 1 || wide != 42)
        return 3;
    FILE *stream = tmpfile();
    if (!stream) return 4;
    if (fputs("0b101010", stream) < 0 || fseek(stream, 0, 0)) return 5;
    int count = fscanf(stream, "%i", &from_stream);
    fclose(stream);
    if (count != 1 || from_stream != 42) return 6;
    printf("%d\n", wide);
    return 0;
}
