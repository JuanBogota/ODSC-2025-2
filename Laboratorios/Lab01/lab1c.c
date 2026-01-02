#include <stdio.h>

int main() {
    int numVectors;
    int v, i, size;
    float values[2000];
    float min;

    scanf("%d", &numVectors);

    for (v = 0; v < numVectors; v++) {
        scanf("%d", &size);

        for (i = 0; i < size; i++) {
            scanf("%f", &values[i]);
        }

        min = values[0];
        for (i = 1; i < size; i++) {
            if (values[i] < min) {
                min = values[i];
            }
        }

        printf("%.6f\n", min);
    }

    return 0;
}
