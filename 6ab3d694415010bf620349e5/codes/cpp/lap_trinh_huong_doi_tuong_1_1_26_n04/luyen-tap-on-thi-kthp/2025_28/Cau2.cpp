#include <bits/stdc++.h>
using namespace std;

class MatHang{
    private:
        string maHang, tenHang, hangSX;
        int tgbh;
        double donGia;
    public:
        MatHang(){
            maHang = tenHang = hangSX = "";
            tgbh = 0;
            donGia = 0.0;
        }
        void nhap(){
            cout << "Nhap ma hang: ";
            getline(cin >> ws, maHang);
            cout << "Nhap ten hang: ";
            getline(cin >> ws, tenHang);
            cout << "Nhap hang san xuat: ";
            getline(cin >> ws, hangSX);
            cout << "Nhap thoi gian bao hanh: ";
            cin >> tgbh;
            cout << "Nhap don gia: ";
            cin >> donGia;
        }
        void xuat(){
            cout << "Ma hang: " << maHang 
            << ", ten hang: " << tenHang
            << ", hang san xuat: " << hangSX
            << ", thoi gian bao hanh: " << tgbh
            << ", don gia: " << donGia;
        }
        double getDonGia(){
            return donGia;
        }
        string getHangSX(){
            return hangSX;
        }
};

class DienThoai : public MatHang{
    private:
        string hdh;
    public:
        DienThoai(){
            hdh = "";
        }
        void nhap(){
            MatHang::nhap();
            cout << "Nhap he dieu hanh: ";
            getline(cin >> ws, hdh);
        }
        void xuat(){
            MatHang::xuat();
            cout << ", he dieu hanh: " << hdh << endl;
        }
};

int main() {
    int n;
    do{
        cout << "Nhap n (1 < n < 100): ";
        cin >> n;
    } while(n <= 1 || n >= 100);
    DienThoai dt[100];
    
    cout << "\n===============NHAP DU LIEU===============\n";
    for(int i = 0; i < n; i++){
        cout << "Dien thoai thu " << i+1 << ":\n";
        dt[i].nhap();
    }
    cout << endl;
    
    cout << "\n===============XUAT DU LIEU===============\n";
    for(int i = 0; i < n; i++){
        cout << "Dien thoai thu " << i+1 << ":\n";
        dt[i].xuat();
    }
    cout << endl;
    
    cout << "\n===============TIM KIEM DU LIEU===============\n";
    double a, b;
    do{
        cout << "Nhap doan gia tien xac dinh [a,b] (a > 0 && b > 0 && a < b): ";
        cin >> a >> b;
    } while(a <= 0 || b <= 0 || a >= b);
    string hang;
    // ===================MANG CO SAN===================
    // do{
    //     cout << "Nhap hang can tim: ";
    //     getline(cin >> ws, hang);
    //     if(!any_of(dt, dt+n, [&](DienThoai x){return x.getHangSX() == hang;})) cout << "Vui long nhap dung hang!\n";
    // } while(!any_of(dt, dt+n, [&](DienThoai x){return x.getHangSX() == hang;}));
    // cout << "==> Cac dien thoai trong khoan [" << a << ", " << b << "]:\n";
    // ===================TU VIET===================
    bool check = false;
    do{
        check = false;
        cout << "Nhap hang can tim: ";
        getline(cin >> ws, hang);
        for(int i = 0; i < n; i++){
            if(dt[i].getHangSX() == hang){
                check = true;
                break;
            }
        }
        if(!check) cout << "Vui long nhap dung hang!\n";
    } while(!check);
    cout << "==> Cac dien thoai trong khoan [" << a << ", " << b << "]:\n";
    for(int i = 0; i < n; i++){
        if(dt[i].getDonGia() >= a && dt[i].getDonGia() <= b && dt[i].getHangSX() == hang){
            dt[i].xuat();
        }
    }
    cout << endl;
    
    sort(dt, dt+n, [](DienThoai a, DienThoai b){
        return a.getDonGia() < b.getDonGia();
    });
    cout << "==> Cac dien thoai re nhat o cua hang:\n";
    for(int i = 0; i < n; i++){
        if(dt[i].getDonGia() == dt[0].getDonGia()){
            cout << "Dien thoai thu " << i+1 << ":\n";
            dt[i].xuat();
        }
    }
    cout << endl;
    
    return 0;
}
