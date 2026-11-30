static int identity(int value) { return value; }

int main(void) {
    int (*callback)(long) = &identity;
    return callback(1);
}
