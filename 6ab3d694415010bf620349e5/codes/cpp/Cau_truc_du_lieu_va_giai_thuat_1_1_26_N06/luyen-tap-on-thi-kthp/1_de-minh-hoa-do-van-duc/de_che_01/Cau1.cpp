#include <bits/stdc++.h>
using namespace std;

int k = 0; //1 phép gán
    for(int i=2;i<=n;i++) //1 phép gán, n phép so sánh, n-1 phép lặp
    {
        int ok=1; //n-1 phép gán
        for(int j=1;j<=k;j++) //n-1 phép gán, n-1 phép so sánh, 0 phép tăng
        if(a[i]==a[j])
        {
            ok=0;
            break;
        }
        if(ok) a[++k]=a[i]; 
    }
    n=k; //1 phép gán