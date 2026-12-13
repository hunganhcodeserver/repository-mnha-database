for(int i=1, j=n; i<j; i++, j--)
// 2 phép gán, n/2+1 phép so sánh,
// n/2 phép tăng i, n/2 phép giảm j

    if(a[i]>a[j]) 
    // n/2 phép so sánh
    {
        t=a[i];
        a[i]=a[j];
        a[j]=t;
        // 3*n/2 phép gán (tối đa)
    }
    else
    {
        if(a[i]*a[j]%2==0)
        // n/2 phép nhân, n/2 phép chia lấy dư,
        // n/2 phép so sánh
            a[i] = 2*a[j];
            // n/2 phép nhân, n/2 phép gán (tối đa)
    }