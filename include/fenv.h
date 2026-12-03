#pragma once
/* C23 <fenv.h> — 浮動小数点環境。型・値は glibc x86-64 ABI と一致。 */

/* glibc x86-64 と同一サイズ・整列 (32 byte, align 4)。
   内部表現に依存しないよう不透明なバイト列として定義する。 */
typedef struct {
    unsigned int  __align;
    unsigned char __data[28];
} fenv_t;

typedef unsigned short fexcept_t;

#define FE_INVALID    0x01
#define FE_DIVBYZERO  0x04
#define FE_OVERFLOW   0x08
#define FE_UNDERFLOW  0x10
#define FE_INEXACT    0x20
#define FE_ALL_EXCEPT (FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW | FE_UNDERFLOW | FE_INEXACT)

#define FE_TONEAREST  0x000
#define FE_DOWNWARD   0x400
#define FE_UPWARD     0x800
#define FE_TOWARDZERO 0xc00

#define FE_DFL_ENV ((const fenv_t*)-1)

int feclearexcept(int excepts);
int fegetexceptflag(fexcept_t* flagp, int excepts);
int feraiseexcept(int excepts);
int fesetexceptflag(const fexcept_t* flagp, int excepts);
int fetestexcept(int excepts);

int fegetround(void);
int fesetround(int rounding_mode);

int fegetenv(fenv_t* envp);
int feholdexcept(fenv_t* envp);
int fesetenv(const fenv_t* envp);
int feupdateenv(const fenv_t* envp);
