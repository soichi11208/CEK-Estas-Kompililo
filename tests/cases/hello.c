// hello.c - cc23 の自己テスト用ミニマムプログラム
// プリプロセッサ実装前のため printf を直接宣言する。
int printf(const char* fmt, ...);

int main(void) {
    printf("Hello, World!\n");
    return 0;
}
