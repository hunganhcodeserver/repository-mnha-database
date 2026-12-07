
========== HAM SAP XEP ==========
sort(dt, dt+n, [](DienThoai a, DienThoai b){
    return a.getDonGia() < b.getDonGia();
});
- Tang dan: <
- Giam dan: >
- sort() la cau lenh -> CO dau ; o cuoi

========== HAM SO SANH ==========
any_of(dt, dt+n, [&](DienThoai x){
    return x.getHangSX() == hang;
})
- any_of(): Co it nhat 1 phan tu thoa man -> true
- !any_of(): Khong co phan tu nao thoa man -> true
- [ ]: Khong su dung bien ben ngoai
- [&]: Su dung bien ben ngoai bang tham chieu

========== LUU Y DAU ; ==========
- sort(...);       -> CO dau ;
- any_of(...);     -> CO dau ; neu dung doc lap
- if(any_of(...))  -> KHONG co ; sau any_of()
- while(any_of())  -> KHONG co ; sau any_of()
- ; dat sau than lenh cua if/while neu can
