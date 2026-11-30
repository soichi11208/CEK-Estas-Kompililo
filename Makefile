# cc23 - 小規模なC23コンパイラ(Linux amd64, x86-64)
# セットアップ:      make
# テスト:            make test
# 自己ビルド検証:     make test-bootstrap
# クリーン:          make clean
#
# CMake: cmake -B build -G Ninja && cmake --build build
# Meson : meson setup build && ninja -C build
CC ?= cc
CFLAGS ?= -std=c11 -O2 -Wall -Wextra -Wno-unused-parameter
SRC := $(wildcard src/*.c)
HDR := $(wildcard src/*.h)
OUT := build/cc23
BOOTSTRAP_DIR := build/bootstrap
STAGE1_ASM := $(patsubst src/%.c,$(BOOTSTRAP_DIR)/stage1/%.s,$(SRC))
STAGE2_ASM := $(patsubst src/%.c,$(BOOTSTRAP_DIR)/stage2/%.s,$(SRC))

all: $(OUT)

$(OUT): $(SRC) $(HDR)
	mkdir -p "$(@D)"
	$(CC) $(CFLAGS) $(SRC) -o $@

test: $(OUT)
	sh tests/run_tests.sh "$(OUT)"

$(BOOTSTRAP_DIR)/stage1/%.s: src/%.c $(OUT) $(HDR) $(wildcard include/*.h include/sys/*.h)
	mkdir -p "$(@D)"
	"$(OUT)" -S -o "$@" "$<"

$(BOOTSTRAP_DIR)/stage1/cc23: $(STAGE1_ASM)
	$(CC) -o "$@" $^ -lm

$(BOOTSTRAP_DIR)/stage2/%.s: src/%.c $(BOOTSTRAP_DIR)/stage1/cc23 $(HDR) $(wildcard include/*.h include/sys/*.h)
	mkdir -p "$(@D)"
	"$(BOOTSTRAP_DIR)/stage1/cc23" -S -o "$@" "$<"

$(BOOTSTRAP_DIR)/stage2/cc23: $(STAGE2_ASM)
	$(CC) -o "$@" $^ -lm

test-bootstrap: $(BOOTSTRAP_DIR)/stage2/cc23
	diff -r -x cc23 "$(BOOTSTRAP_DIR)/stage1" "$(BOOTSTRAP_DIR)/stage2"
	sh tests/run_tests.sh "$(BOOTSTRAP_DIR)/stage1/cc23"
	sh tests/run_tests.sh "$(BOOTSTRAP_DIR)/stage2/cc23"

# 自己ビルド済みコンパイラを build/cc23-self として配置する
self: $(BOOTSTRAP_DIR)/stage2/cc23
	cp "$<" build/cc23-self

clean:
	rm -rf build

.PHONY: all test test-bootstrap self clean
.DELETE_ON_ERROR:
