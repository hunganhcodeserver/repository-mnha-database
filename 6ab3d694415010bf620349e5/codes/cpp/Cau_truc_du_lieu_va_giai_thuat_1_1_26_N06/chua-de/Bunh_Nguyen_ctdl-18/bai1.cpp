int k=0; // 1 phép gán
for(int i=1;i<=n;i++) // 1 gán, n so sánh, n+1 tăng
    for(int j=i+1;j<=n;j++)
        if((a[i]+a[j])%2==0 && a[i]>a[j])
            k++;
return k;