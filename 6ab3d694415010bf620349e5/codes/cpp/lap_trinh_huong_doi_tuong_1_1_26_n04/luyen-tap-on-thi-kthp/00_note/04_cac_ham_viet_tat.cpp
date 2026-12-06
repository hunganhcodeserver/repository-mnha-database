//ham sap xep (giam >, tang <)

sort(a, a+n, [](DienThoai a, DienThoai b){
    return a.getGia() < b.getGia();
});


// ham so sanh

/*==========in ra==========*/
if(!any_of(dt, dt+n, [&](DienThoai x){
    return x.getHangSX() == hang;
})) cout << "Vui long nhap dung hang!\n";
/*==========kiem tra==========*/
while(!any_of(dt, dt+n, [&](DienThoai x){
    return x.getHangSX() == hang;
}));

