#include <stdio.h>

int main() {
    int n;
    char op;
    float a, b;
    int i;

    scanf("%d", &n);

    for (i = 0; i < n; i++) {
        scanf(" %c", &op);
        scanf("%f", &a);
        scanf("%f", &b);

        switch (op) {
            case '+':
                printf("%f\n", a + b);
                break;
            case '-':
                printf("%f\n", a - b);
                break;
            case '*':
                printf("%f\n", a * b);
                break;
            case '/':
                if (b != 0) {
                    printf("%f\n", a / b);
                } else {
                    printf("Error: division por cero\n");
                }
                break;
            default:
                printf("Operador no valido\n");
        }
    }

    return 0;
}
