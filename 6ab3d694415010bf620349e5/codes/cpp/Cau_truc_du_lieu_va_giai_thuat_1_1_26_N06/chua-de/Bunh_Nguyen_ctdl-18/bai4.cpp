#include <bits/stdc++.h>
using namespace std;

void vunDong(int a[], int n, int i){
    int max = i;
    int trai = 2 * i + 1;
    int phai = 2 * i + 2;
    if(trai < n && a[trai] > a[max]){
        max = trai;
    }
    if(phai < n && a[phai] > a[max]){
        max = phai;
    }
    if(max != i){
        int tmp = a[i];
        a[i] = a[max];
        a[max] = tmp;
        vunDong(a, n, max);
    }
}

void heapSort(int a[], int n){
    for(int i = n / 2 - 1; i >= 0; i--){
        vunDong(a, n, i);
    }
    for(int i = n - 1; i > 0; i--){
        int tmp = a[0];
        a[i] = a[max];
        a[max] = tmp;
        vunDong(a,i,0);
    }
}
