#include <bits/stdc++.h>
using namespace std;

class Hang{
   private:
       string maHang;
       string tenHang;
       int soLuong;
       double donGia;
   public:
       Hang(){
           maHang = tenHang = "";
           soLuong = 0;
           donGia = 0.0;
       }
       void nhap(){
           cout << "Nhap ma hang: ";
           getline(cin >> ws, maHang);
           cout << "Nhap ten hang: ";
           getline(cin >> ws, tenHang);
           cout << "Nhap so luong: ";
           cin >> soLuong;
           cout << "Nhap don gia: ";
           cin >> donGia;
       }
       void xuat(){
           cout << "Ma hang: " << maHang
           << ", ten hang: " << tenHang
           << ", so luong: " << soLuong
           << ", don gia: " << donGia;
       }
       string getMaHang(){
           return maHang;
       }
       string getTenHang(){
           return tenHang;
       }
       double getDonGia(){
           return donGia;
       }
};

class MayGiat : public Hang{
    private:
        double soCanKg;
    public:
        MayGiat(){
            soCanKg = 0.0;
        }
        void nhap(){
            Hang::nhap();
            cout << "Nhap so can (kg): ";
            cin >> soCanKg;
        }
        void xuat(){
            Hang::xuat();
            cout << ", so can (kg): " << soCanKg << endl;
        }
        double getSoCanKg(){
            return soCanKg;
        }
};

int main() {
    int n;
    do{
        cout << "Vui long nhap n (1<=n<=100): ";
        cin >> n;
    } while(n < 1 || n > 100);
    MayGiat mg[100];
    
    cout << "\n==========NHAP DU LIEU==========\n";
    for(int i = 0; i < n; i++){
        cout << "May giat thu " << i+1 << ":\n";
        mg[i].nhap();
    }
    
    cout << "\n==========XUAT DU LIEU==========\n";
    for(int i = 0; i < n; i++){
        cout << "May giat thu " << i+1 << ":\n";
        mg[i].xuat();
    }
    
    cout << "\n==========TIM DU LIEU==========\n";
    string timKiem;
    cout << "Nhap ma hang hoac ten hang cua may giat bat ki de tim kiem: ";
    getline(cin >> ws, timKiem);
    cout << "==> Nhung may giat tim duoc:\n";
    bool checkTim = false;
    for(int i = 0; i < n; i++){
        if(mg[i].getMaHang() == timKiem || mg[i].getTenHang() == timKiem){
            mg[i].xuat();
            checkTim = true;
        }
    }
    if(!checkTim) cout << "Nhap thong tin sai nen khong tim duoc!\n";
    
    // Tim may giat co don gia nho nhat
    int giaMin = -1;
    bool check = false; //tim min co xac dinh (may giat tu 6kg tro len)
    for(int i = 0; i < n; i++){
        if(mg[i].getSoCanKg() >= 6){
            if(giaMin == -1 || mg[i].getDonGia() < mg[giaMin].getDonGia()){
                giaMin = i;
                check = true;
            }
        }
    }
    cout << "\n==========XUAT DU LIEU MAY GIAT RE NHAT TU 6 KG TRO LEN==========\n";
    if(check){
        for(int i = 0; i < n; i++){
            if(mg[i].getSoCanKg() >= 6 && mg[i].getDonGia() == mg[giaMin].getDonGia()){
                cout << "May giat thu " << i+1 << ":\n";
                mg[i].xuat();
            }
        }
    } else {
        cout << "Khong co may giat nao tren 6kg!\n";
    }
    
    return 0;
}
