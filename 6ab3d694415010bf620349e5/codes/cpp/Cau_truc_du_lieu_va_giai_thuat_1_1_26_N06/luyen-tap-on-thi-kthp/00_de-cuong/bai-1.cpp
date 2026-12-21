/*Tính số phép toán cơ bản nhiều nhất mà thuật toán dưới đây cần phải thực hiện. 
Xác định độ phức tạp tiệm cận của thuật toán.*/

Câu 1:

f = 0; // 1 phép gán
for (i = 0 ; i<= n-1; i++){ //1 phép gán, n+1 phép so sánh, n phép tăng
    p = 1; //n phép gán
    for (j = 1; j<n; j+=2) //n phép gán, n(n-1)/2+n phép so sánh, n(n-1)/2 phép lặp
        if(i!=j) //n(n-1)/2 phép kiểm tra
            p = p *(u-x[j])/(x[i]-x[j])+x[i]; //5 phép toán, n(n-1)/2 phép gán
    f = f + p*y[i]; //n phép gán, 2n phép toán
}
return f; //1 phép trả về

Câu 2:

P = y[0] + t*D[0]; //1 phép gán, 2 phép toán
for(j=2; j<=n; j++){  //1 phép gán, n phép so sánh, n-1 phép lặp
    for(i=0; i<=n-j; i+=2) //1 phép gán, n^2/4+(n-1) phép so sánh, n^2/4 phép lặp
        D[i] = D[i+1] - D[i]; // n^2/4 phép gán, n^2/4 phép toán
    t = t*(t-j+1)/j; //n-1 phép gán, 4(n-1) phép toán
    P = P + t*D[0]; //n-1 phép gán, 2(n-1) phép toán
}
return P; //1 phép trả về

Câu 3:

max = 0; //1 phép gán
for(j=0;j<=n-1;j++){ //1 phép gán, n+1 so sánh, n phép lặp
    tongcot = 0; //n phép gán
    for (i = 1; i<n; i+=3) //n phép gán, n(n-1)/3+n phép so sánh, n(n-1)/3 phép lặp
        tongcot = tongcot + fabs(a[i][j]); //2 phép toán, nhiều nhất n(n-1)/3 phép gán
    if(max<tongcot) //n phép so sánh
        max = tongcot; //nhiều nhất n phép gán
}
return max; //1 phép trả về

Câu 4:

for (i = 0; i<=n/2; i++){ //1 phép gán, n/2+2 phép so sánh, n/2+1 phép lặp
    posmin = i; //n/2 phép gán
    for (j = i+1; j<=n-1; j++){ //n/2+1 phép gán, 3()+1 phép so sánh, 2n+(n+1/2) phép lặp
        if (A[p].Key > A[j].Key)
            posmin = j ;
        if (posmin == i ){
            tg = A[i] ;
            A[i] = A[p];
            A[p]= tg ;
        }
    }
}

Câu 5:

Found = 0;
i = 1;
j = n;
while(i<=j && !Found){
    mid = (i+j) / 2;
    if(k==S[mid])
    Found = 1;
    else if(k < S[mid])
        j = mid - 1;
    else
        i = mid+1;
}
return Found;

Câu 6:

for (int i=1;i<=10;i++)
    for(j=i;j<=n;j++)
        if((a[i]+b[j])%2==0)
        {
            if(a[i]>b[j]) return false;
        }
return true;