#include <limits.h>

int classify(unsigned value) {
    switch (value) {
    case -1: return 0;
    case UINT_MAX: return 1;
    }
    return 2;
}
