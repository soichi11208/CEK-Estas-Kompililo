# CEK

CEK(CEK Estas Kompililo)は、C言語で実装されたx86-64 Linux向けのCコンパイラです。C11/17/23をビルドできます。プリプロセッサ、アセンブラ、リンカを内蔵しています。musl libcのx86_64向けビルドが成功しています。

## ビルドと実行

C コンパイラ、Meson、Ninja が必要です。

```sh
meson setup build-meson
meson compile -C build-meson
./build-meson/cek -std=c23 hello.c -o hello
./hello
```

## テスト

```sh
meson test -C build-meson
```

全テストを通常ビルドと自己ビルドの両段階で実行し、自己ビルドで生成したアセンブリが一致することを確認します。自己ビルドの検証だけを実行するには `meson test -C build-meson --suite bootstrap` を使います。

## ライセンス

Unlicense または MIT-0 を選べます。詳細は [LICENSE](LICENSE) を参照してください。
