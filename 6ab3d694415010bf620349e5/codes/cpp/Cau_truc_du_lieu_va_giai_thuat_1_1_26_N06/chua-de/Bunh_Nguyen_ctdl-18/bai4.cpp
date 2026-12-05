#include <bits/stdc++.h>
using namespace std;

void heapSort(int a[], int n){
    for(int i = n / 2 - 1; i >= 0; i--){
        vunDong(a, n, i);
    }
    for(int i = n - 1; i > 0; i--){
        int tmp = a[0];
        a[0] = a[i];
        a[i] = tmp;
        vunDong(a,i,0);
    }
}
