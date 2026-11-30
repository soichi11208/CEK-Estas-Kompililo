static int identity(int value) { return value; }

int main(void) {
    return ((int (*)(int))identity)();
}
