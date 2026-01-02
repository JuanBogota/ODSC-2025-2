#include <stdlib.h>
#include <stdio.h>

int  main(){
  int n, i;
  float a, b;
  scanf("%d", &n);
  for(i = 0; i < n; i++){
        scanf("%f", &a);
        scanf("%f", &b);
        if( a > b){
          printf("%.6f\n", a);
        }else{
          printf("%.6f\n", b);
        }
  }
  return 0;
}