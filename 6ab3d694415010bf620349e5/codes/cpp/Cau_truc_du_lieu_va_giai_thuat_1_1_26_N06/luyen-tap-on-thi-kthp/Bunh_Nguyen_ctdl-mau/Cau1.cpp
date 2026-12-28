int Count2(int *a,int n)
{
    int k=0; //1 phép gán
    for(int i=1;i<=n;i++) //1 phép gán, n+1 phép so sánh, n phép lặp
        for(int j=i+1;j<=n;j++) //n phép gán, n(n+1)/2 phép so sánh, n(n-1)/2 phép lặp
            if((a[i]+a[j])%2==0 && a[i]>a[j]) //n(n-1)/2 phép gán, n(n-1)/2 phép logic, 2(n(n-1)/2) phép so sánh, 2(n(n-1)/2) phép toán
                k++; //n(n+1)/2 phép tăng
    return k; //1 phép trả về
}