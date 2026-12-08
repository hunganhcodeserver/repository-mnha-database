int Count2(int *a,int n)
{
    int k=0;
    for(int i=1;i<=n;i++)
        for(int j=i+1;j<=n;j++)
            if((a[i]+a[j])%2==0 && a[i]>a[j])
                k++;
    return k;
}