max = 0; //1 phép gán
for(j=0;j<=n-1;j++){ //1 phép gán, n+1 phép so sánh, n phép tăng
    tongcot = 0; //n phép gán
    for (i = 0; i<=n-1; i++) //n phép gán, n(n+1) phép so sánh, n^2 phép tăng
        tongcot = tongcot + fabs(a[i][j]); //n^2 phép gán, n^2 phép toán, n^2 phép giá trị tuyệt đối
    if(max<tongcot) //n phép so sánh
        max = tongcot; //tối đa n phép gán
}
return max; //1 phép trả về