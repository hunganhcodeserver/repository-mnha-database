

// ham so sanh
if(!any_of(dt, dt+n, [&](DienThoai x){
    return x.getHangSX() == hang;
})) cout << "Vui long nhap dung hang!\n";
