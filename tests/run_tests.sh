#!/bin/sh
# cc23 テストランナー: tests/cases/*.c をコンパイル&実行し、期待出力と比較する。
# tests/reject/*.c はコンパイルエラーと .expect の診断文を確認する。
CC23="${1:-./build/cc23}"
TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/cc23-tests.XXXXXX") || exit 1
trap 'rm -rf "$TMP_DIR"' EXIT
trap 'exit 1' HUP INT TERM
PASS=0; FAIL=0
for f in tests/cases/*.c; do
    [ -e "$f" ] || continue
    base="${f%.c}"
    name="$(basename "$base")"
    expect="$base.expect"
    bin="$TMP_DIR/$name"
    log="$TMP_DIR/$name.log"
    if ! "$CC23" -o "$bin" "$f" > "$log" 2>&1; then
        echo "FAIL: $name (compile)"
        cat "$log"
        FAIL=$((FAIL+1)); continue
    fi
    if actual="$("$bin")"; then
        :
    else
        status=$?
        echo "FAIL: $name (exit $status)"
        FAIL=$((FAIL+1))
        continue
    fi
    if [ "$actual" = "$(cat "$expect")" ]; then
        echo "PASS: $name"
        PASS=$((PASS+1))
    else
        echo "FAIL: $name (output)"
        printf '  expected: %s\n  actual:   %s\n' "$(cat "$expect")" "$actual"
        FAIL=$((FAIL+1))
    fi
done
for f in tests/reject/*.c; do
    [ -e "$f" ] || continue
    base="${f%.c}"
    name="$(basename "$base")"
    log="$TMP_DIR/reject-$name.log"
    extra=""
    case "$name" in c17_*) extra="--std=c17" ;; esac
    "$CC23" $extra -S -o "$TMP_DIR/reject-$name.s" "$f" >"$log" 2>&1
    status=$?
    if [ "$status" -eq 1 ] && grep -Fq -f "$base.expect" "$log"; then
        echo "PASS: $name (rejected)"
        PASS=$((PASS+1))
    else
        echo "FAIL: $name (expected diagnostic, exit $status)"
        cat "$log"
        FAIL=$((FAIL+1))
    fi
done
for f in tests/c17/*.c; do
    [ -e "$f" ] || continue
    base="${f%.c}"
    name="$(basename "$base")"
    expect="$base.expect"
    bin="$TMP_DIR/c17-$name"
    log="$TMP_DIR/c17-$name.log"
    if ! "$CC23" --std=c17 -o "$bin" "$f" > "$log" 2>&1; then
        echo "FAIL: $name (compile)"
        cat "$log"
        FAIL=$((FAIL+1)); continue
    fi
    if ! actual="$("$bin")"; then
        echo "FAIL: $name (exit $?)"
        FAIL=$((FAIL+1)); continue
    fi
    if [ "$actual" = "$(cat "$expect")" ]; then
        echo "PASS: $name"
        PASS=$((PASS+1))
    else
        echo "FAIL: $name (output)"
        printf '  expected: %s\n  actual:   %s\n' "$(cat "$expect")" "$actual"
        FAIL=$((FAIL+1))
    fi
done
echo "-----"
echo "passed: $PASS  failed: $FAIL"
[ "$FAIL" = "0" ]
