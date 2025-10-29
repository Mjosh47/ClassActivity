#include <stdio.h>

extern unsigned long long fact_asm(unsigned long long n);

int main(void) {
    unsigned int n;
    printf("Enter a non-negative integer (<=20 ): ");
    if (scanf("%u", &n) != 1) {
        printf("Invalid input\n");
        return 1;
    }

    unsigned long long res = fact_asm(n);
    printf("%u! = %llu\n", n, res);
    return 0;
}
