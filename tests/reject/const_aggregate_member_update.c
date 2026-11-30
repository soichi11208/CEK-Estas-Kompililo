struct Record { int values[2]; };
void test(const struct Record *record) {
    record->values[1] += 7;
}
