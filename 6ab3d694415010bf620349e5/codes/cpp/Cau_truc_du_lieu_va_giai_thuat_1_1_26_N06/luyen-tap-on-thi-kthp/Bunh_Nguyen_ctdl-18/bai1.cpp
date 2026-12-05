int k=0;                      // 1 gán
for(int i=1;i<=n;i++)         // 1 gán, n+1 so sánh, n tăng
    for(int j=i+1;j<=n;j++)   // n gán, n(n+1)/2 so sánh, n(n-1)/2 tăng
        if((a[i]+a[j])%2==0 && a[i]>a[j])   // lặp n(n-1)/2 lần, mỗi lần 2 so sánh + 2 phép tính (+, %), 1 phép logic &&
            k++;              // nhiều nhất n(n-1)/2 phép cộng
return k;                     // 1 trả về