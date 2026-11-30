#pragma once
/* SSE2 内在関数のスカラー実装。
 * cc23 はベクトル型を持たないため、16 バイトの __m128i を
 * 4 x int32(= 8 x int16 = 16 x uint8 を重ねて置いた構造体)で表し、
 * 各命令を lane ごとのループで置き換える。
 * 意味は Intel の命令リファレンスに合わせる(x86 はリトルエンディアン)。
 */
#include <stdint.h>
#include <string.h>

typedef struct __m128i {
    union {
        int32_t i32[4];
        uint32_t u32[4];
        int16_t i16[8];
        uint16_t u16[8];
        uint8_t u8[16];
    } u;
} __m128i;

/* 飽和変換 */
static inline int16_t m128_saturate16(int v) {
    if (v > 32767) v = 32767;
    if (v < -32768) v = -32768;
    return (int16_t)v;
}
static inline uint8_t m128_saturate8u(int v) {
    if (v > 255) v = 255;
    if (v < 0) v = 0;
    return (uint8_t)v;
}

static inline __m128i _mm_setzero_si128(void) {
    __m128i r;
    memset(&r, 0, sizeof(r));
    return r;
}
static inline __m128i _mm_set1_epi32(int a) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.i32[i] = a;
    return r;
}
static inline __m128i _mm_set1_epi16(short a) {
    __m128i r;
    for (int i = 0; i < 8; i++) r.u.i16[i] = (int16_t)a;
    return r;
}
static inline __m128i _mm_set1_epi8(char a) {
    __m128i r;
    for (int i = 0; i < 16; i++) r.u.u8[i] = (uint8_t)a;
    return r;
}
static inline __m128i _mm_setr_epi32(int a0, int a1, int a2, int a3) {
    __m128i r;
    r.u.i32[0] = a0; r.u.i32[1] = a1; r.u.i32[2] = a2; r.u.i32[3] = a3;
    return r;
}
static inline __m128i _mm_setr_epi16(short a0, short a1, short a2, short a3,
                                     short a4, short a5, short a6, short a7) {
    __m128i r;
    r.u.i16[0] = (int16_t)a0; r.u.i16[1] = (int16_t)a1;
    r.u.i16[2] = (int16_t)a2; r.u.i16[3] = (int16_t)a3;
    r.u.i16[4] = (int16_t)a4; r.u.i16[5] = (int16_t)a5;
    r.u.i16[6] = (int16_t)a6; r.u.i16[7] = (int16_t)a7;
    return r;
}
static inline __m128i _mm_load_si128(const __m128i* p) {
    __m128i r;
    memcpy(&r, p, sizeof(r));
    return r;
}
static inline __m128i _mm_loadu_si128(const __m128i* p) { return _mm_load_si128(p); }
static inline __m128i _mm_loadl_epi64(const __m128i* p) {
    __m128i r = _mm_setzero_si128();
    r.u.i32[0] = p->u.i32[0];
    r.u.i32[1] = p->u.i32[1];
    return r;
}
static inline void _mm_store_si128(__m128i* p, __m128i v) { memcpy(p, &v, sizeof(v)); }
static inline void _mm_storeu_si128(__m128i* p, __m128i v) { memcpy(p, &v, sizeof(v)); }
static inline void _mm_storel_epi64(__m128i* p, __m128i v) {
    p->u.i32[0] = v.u.i32[0];
    p->u.i32[1] = v.u.i32[1];
}
static inline int _mm_cvtsi128_si32(__m128i v) { return v.u.i32[0]; }
static inline __m128i _mm_cvtsi32_si128(int a) { return _mm_setr_epi32(a, 0, 0, 0); }

static inline __m128i _mm_add_epi32(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.i32[i] = a.u.i32[i] + b.u.i32[i];
    return r;
}
static inline __m128i _mm_sub_epi32(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.i32[i] = a.u.i32[i] - b.u.i32[i];
    return r;
}
static inline __m128i _mm_add_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) r.u.i16[i] = (int16_t)(a.u.i16[i] + b.u.i16[i]);
    return r;
}
static inline __m128i _mm_sub_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) r.u.i16[i] = (int16_t)(a.u.i16[i] - b.u.i16[i]);
    return r;
}
static inline __m128i _mm_xor_si128(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.u32[i] = a.u.u32[i] ^ b.u.u32[i];
    return r;
}
static inline __m128i _mm_and_si128(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.u32[i] = a.u.u32[i] & b.u.u32[i];
    return r;
}
static inline __m128i _mm_or_si128(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.u32[i] = a.u.u32[i] | b.u.u32[i];
    return r;
}

static inline __m128i _mm_slli_epi16(__m128i a, int count) {
    __m128i r;
    for (int i = 0; i < 8; i++)
        r.u.i16[i] = count >= 16 ? 0 : (int16_t)((uint16_t)a.u.i16[i] << count);
    return r;
}
static inline __m128i _mm_srli_epi16(__m128i a, int count) {
    __m128i r;
    for (int i = 0; i < 8; i++)
        r.u.i16[i] = count >= 16 ? 0 : (int16_t)(a.u.u16[i] >> count);
    return r;
}
static inline __m128i _mm_srai_epi16(__m128i a, int count) {
    __m128i r;
    if (count > 15) count = 15;
    for (int i = 0; i < 8; i++) r.u.i16[i] = (int16_t)(a.u.i16[i] >> count);
    return r;
}
static inline __m128i _mm_slli_epi32(__m128i a, int count) {
    __m128i r;
    for (int i = 0; i < 4; i++)
        r.u.i32[i] = count >= 32 ? 0 : (int32_t)((uint32_t)a.u.i32[i] << count);
    return r;
}
static inline __m128i _mm_srli_epi32(__m128i a, int count) {
    __m128i r;
    for (int i = 0; i < 4; i++)
        r.u.i32[i] = count >= 32 ? 0 : (int32_t)(a.u.u32[i] >> count);
    return r;
}
static inline __m128i _mm_srai_epi32(__m128i a, int count) {
    __m128i r;
    if (count > 31) count = 31;
    for (int i = 0; i < 4; i++) r.u.i32[i] = a.u.i32[i] >> count;
    return r;
}

/* 16 バイト単位のシフト(リトルエンディアンで「左」= 上位バイト側へ) */
static inline __m128i _mm_slli_si128(__m128i a, int count) {
    __m128i r;
    memset(&r, 0, sizeof(r));
    if (count < 0 || count > 15) return r;
    for (int i = 15; i >= count; i--) r.u.u8[i] = a.u.u8[i - count];
    return r;
}
static inline __m128i _mm_srli_si128(__m128i a, int count) {
    __m128i r;
    memset(&r, 0, sizeof(r));
    if (count < 0 || count > 15) return r;
    for (int i = 0; i + count < 16; i++) r.u.u8[i] = a.u.u8[i + count];
    return r;
}

/* dst[i] = src[(imm >> 2*i) & 3] */
static inline __m128i _mm_shuffle_epi32(__m128i a, int imm) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.i32[i] = a.u.i32[(imm >> (2 * i)) & 3];
    return r;
}
#define _MM_SHUFFLE(f3, f2, f1, f0) (((f3) << 6) | ((f2) << 4) | ((f1) << 2) | (f0))

static inline __m128i _mm_insert_epi16(__m128i a, int value, int lane) {
    if (lane >= 0 && lane < 8) a.u.i16[lane] = (int16_t)value;
    return a;
}
static inline int _mm_extract_epi16(__m128i a, int lane) {
    return lane >= 0 && lane < 8 ? (a.u.u16[lane]) : 0;
}

static inline __m128i _mm_mulhi_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) {
        int32_t p = (int32_t)a.u.i16[i] * (int32_t)b.u.i16[i];
        r.u.i16[i] = (int16_t)(p >> 16);
    }
    return r;
}
static inline __m128i _mm_mullo_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) r.u.i16[i] = (int16_t)(a.u.i16[i] * b.u.i16[i]);
    return r;
}
/* 隣接 2 lane を掛けて足し、int32 lane に収める */
static inline __m128i _mm_madd_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) {
        int32_t lo = (int32_t)a.u.i16[2 * i] * (int32_t)b.u.i16[2 * i];
        int32_t hi = (int32_t)a.u.i16[2 * i + 1] * (int32_t)b.u.i16[2 * i + 1];
        r.u.i32[i] = lo + hi;
    }
    return r;
}
/* int32 x2 -> int16(符号飽和): a が下位 4 lane, b が上位 4 lane */
static inline __m128i _mm_packs_epi32(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) r.u.i16[i] = m128_saturate16(a.u.i32[i]);
    for (int i = 0; i < 4; i++) r.u.i16[4 + i] = m128_saturate16(b.u.i32[i]);
    return r;
}
/* int16 x2 -> uint8(0..255 で飽和) */
static inline __m128i _mm_packus_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) r.u.u8[i] = m128_saturate8u(a.u.i16[i]);
    for (int i = 0; i < 8; i++) r.u.u8[8 + i] = m128_saturate8u(b.u.i16[i]);
    return r;
}

static inline __m128i _mm_unpacklo_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) {
        r.u.i16[2 * i] = a.u.i16[i];
        r.u.i16[2 * i + 1] = b.u.i16[i];
    }
    return r;
}
static inline __m128i _mm_unpackhi_epi16(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 4; i++) {
        r.u.i16[2 * i] = a.u.i16[i + 4];
        r.u.i16[2 * i + 1] = b.u.i16[i + 4];
    }
    return r;
}
static inline __m128i _mm_unpacklo_epi8(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) {
        r.u.u8[2 * i] = a.u.u8[i];
        r.u.u8[2 * i + 1] = b.u.u8[i];
    }
    return r;
}
static inline __m128i _mm_unpackhi_epi8(__m128i a, __m128i b) {
    __m128i r;
    for (int i = 0; i < 8; i++) {
        r.u.u8[2 * i] = a.u.u8[i + 8];
        r.u.u8[2 * i + 1] = b.u.u8[i + 8];
    }
    return r;
}
