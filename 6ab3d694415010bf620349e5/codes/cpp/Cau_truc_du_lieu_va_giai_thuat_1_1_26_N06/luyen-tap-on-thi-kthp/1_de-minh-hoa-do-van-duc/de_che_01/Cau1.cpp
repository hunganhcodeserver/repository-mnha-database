#include <bits/stdc++.h>
using namespace std;

int k = 0; // 1 phép gán
for(int i=2;i<=n;i++) // 1 phép gán, n phép so sánh, n-1 phép tăng
{
    int ok=1; // n-1 phép gán
    for(int j=1;j<=k;j++) // n-1 phép gán, tối đa n(n-1)/2 phép so sánh, tối đa n(n-1)/2 phép tăng
        if(a[i]==a[j]) // tối đa n(n-1)/2 phép so sánh
        {
            ok=0; // tối đa n-1 phép gán
            break; // thoát vòng lặp
        }
    if(ok) a[++k]=a[i]; // tối đa n-1 phép kiểm tra, n-1 phép tăng, n-1 phép gán
}
n=k; // 1 phép gán