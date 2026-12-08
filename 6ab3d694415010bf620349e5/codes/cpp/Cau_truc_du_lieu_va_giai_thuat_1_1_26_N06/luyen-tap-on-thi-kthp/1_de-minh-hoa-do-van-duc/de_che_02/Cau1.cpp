max = 0;
for(j=0;j<=n-1;j++){
    tongcot = 0;
    for (i = 0; i<=n-1; i++)
        tongcot = tongcot + fabs(a[i][j]);
    if(max<tongcot)
        max = tongcot;
}
return max;