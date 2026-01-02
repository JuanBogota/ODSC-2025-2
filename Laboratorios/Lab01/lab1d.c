#include <stdio.h>
#define MAX 2000

void leerVector(int v[], int n) {
    int i;
    for (i = 0; i < n; i++) {
        scanf("%d", &v[i]);
    }
}

int sumarVector(int v[], int n) {
    int i;
    int suma = 0;
    for (i = 0; i < n; i++) {
        suma += v[i];
    }
    return suma;
}

int main() {
    int t;
    int n;
    int v[MAX];
    int i;

    scanf("%d", &t);

    for (i = 0; i < t; i++) {
        scanf("%d", &n);
        leerVector(v, n);
        printf("%d\n", sumarVector(v, n));
    }

    return 0;
}