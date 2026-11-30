#include <stdio.h>

#define ADD_TWO(x) ((x) + 2)
#define ALIAS ALIAS_AGAIN
#define ALIAS_AGAIN ADD_TWO
#define RETURN_FUNCTION() ADD_TWO
#define OPEN ADD_TWO(
#define EMPTY
#define OPTIONAL(...) (0 __VA_OPT__(+ 1))
#define PASS(x) x
#define APPLY(f, argument) f(argument)
#define NUMBER 5
#define STR(x) #x
#define STR_EXPANDED(x) STR(x)
#define PASTE(a,b) a##b
#define SYMBOL f
#define LOOP_A LOOP_B
#define LOOP_B LOOP_A

typedef struct Record Record;
struct Record { int left; int right; };

int main(void) {
    int LOOP_A = 12;
    int PASTE(SYMBOL, 1) = 40;
    Record record = {3, 4};
    printf("%d %d %d %d %d %d\n", ALIAS(1), RETURN_FUNCTION()(2),
           PASS(PASS(5)), APPLY(ALIAS, NUMBER), LOOP_A, SYMBOL1);
    printf("%s %s %d\n", STR(NUMBER), STR_EXPANDED(NUMBER), record.left + record.right);
    printf("%d %d %d\n", OPEN 8), OPTIONAL(EMPTY), OPTIONAL(EMPTY, EMPTY));
    return 0;
}
