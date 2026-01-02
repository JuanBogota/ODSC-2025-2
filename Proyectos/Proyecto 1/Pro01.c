#include <stdio.h>
#include <string.h>

#define MAX 350000

static void normalize(const char **p, int *len) {
    const char *s = *p;
    int l = *len;
    int i = 0;
    while (i < l - 1 && s[i] == '0') i++;
    *p = s + i;
    *len = l - i;
}

static int cmp_num(const char *a, int la, const char *b, int lb) {
    if (la < lb) return -1;
    if (la > lb) return 1;
    return memcmp(a, b, la);
}

static void mul_digit(const char *b, int lb, int d, char *out, int *lout) {
    int i, carry, prod, bi, k;
    if (d == 0) {
        out[0] = '0';
        *lout = 1;
        return;
    }
    carry = 0;
    k = 0;
    for (i = lb - 1; i >= 0; i--) {
        bi = b[i] - '0';
        prod = bi * d + carry;
        out[k++] = (char)('0' + (prod % 10));
        carry = prod / 10;
    }
    while (carry) {
        out[k++] = (char)('0' + (carry % 10));
        carry /= 10;
    }
    {
        int s = 0, e = k - 1;
        while (s < e) { char t = out[s]; out[s]=out[e]; out[e]=t; s++; e--; }
        *lout = k;
    }
}

static void sub_num(const char *a, int la, const char *b, int lb, char *out, int *lout) {
    int ia, ib, k, da, db, diff, carry;
    ia = la - 1;
    ib = lb - 1;
    k = 0;
    carry = 0;
    while (ia >= 0 || ib >= 0) {
        da = (ia >= 0) ? (a[ia] - '0') : 0;
        db = (ib >= 0) ? (b[ib] - '0') : 0;
        diff = da - db - carry;
        if (diff < 0) { diff += 10; carry = 1; } else { carry = 0; }
        out[k++] = (char)('0' + diff);
        ia--; ib--;
    }
    while (k > 1 && out[k-1] == '0') k--;
    {
        int s = 0, e = k - 1;
        while (s < e) { char t = out[s]; out[s]=out[e]; out[e]=t; s++; e--; }
    }
    *lout = k;
}

static void push_digit(char *temp, int *lt, char d) {
    if (*lt == 1 && temp[0] == '0') { temp[0] = d; }
    else { temp[*lt] = d; (*lt)++; temp[*lt] = '\0'; }
}

static void trim_inplace(char *s, int *len) {
    int i = 0, l = *len, j;
    while (i < l - 1 && s[i] == '0') i++;
    if (i > 0) {
        for (j = 0; j + i < l; j++) s[j] = s[j + i];
        l -= i;
        s[l] = '\0';
        *len = l;
    }
}

static void divide(const char *A, const char *B,
                   char *Q, int *lq, char *R, int *lr) {
    const char *a = A, *b = B;
    int la = (int)strlen(a), lb = (int)strlen(b);
    int i, qdigit, lprod, ltmp2, lo, hi, mid, cmp;
    char temp[MAX + 3];
    char prod[MAX + 3];
    char tmp2[MAX + 3];
    int lt;

    normalize(&a, &la);
    normalize(&b, &lb);

    Q[0] = '\0';
    *lq = 0;

    temp[0] = '0'; temp[1] = '\0'; lt = 1;

    for (i = 0; i < la; i++) {
        push_digit(temp, &lt, a[i]);
        trim_inplace(temp, &lt);

        lo = 0; hi = 9; qdigit = 0;
        while (lo <= hi) {
            mid = (lo + hi) / 2;
            mul_digit(b, lb, mid, prod, &lprod);
            cmp = cmp_num(prod, lprod, temp, lt);
            if (cmp <= 0) { qdigit = mid; lo = mid + 1; }
            else { hi = mid - 1; }
        }

        if (qdigit > 0) {
            mul_digit(b, lb, qdigit, prod, &lprod);
            sub_num(temp, lt, prod, lprod, tmp2, &ltmp2);
            memcpy(temp, tmp2, ltmp2);
            temp[ltmp2] = '\0';
            lt = ltmp2;
        }

        Q[*lq] = (char)('0' + qdigit);
        (*lq)++;
    }

    Q[*lq] = '\0';
    trim_inplace(Q, lq);
    memcpy(R, temp, lt);
    R[lt] = '\0';
    *lr = lt;
    trim_inplace(R, lr);
}

int main(void) {
    int t, i;
    static char a[MAX + 3], b[MAX + 3];
    static char q[MAX + 3], r[MAX + 3];
    int lq, lr;

    if (scanf("%d", &t) != 1) return 0;
    for (i = 0; i < t; i++) {
        if (scanf("%s", a) != 1) return 0;
        if (scanf("%s", b) != 1) return 0;
        divide(a, b, q, &lq, r, &lr);
        printf("%s\n", q);
        printf("%s\n", r);
    }
    return 0;
}
