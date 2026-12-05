#include <bits/stdc++.h>
using namespace std;

class QLH{
    private:
        string maHang, tenHang, xuatXu;
        int loaiHang, soLuong;
    public:
        QLH(){
            maHang = tenHang = xuatXu = "";
            loaiHang = soLuong = 0;
        }
        void nhap(){
            cout << "Nhap ma hang: ";
            getline(cin >> ws, maHang);
            cout << "Nhap ten hang: ";
            getline(cin >> ws, tenHang);
            cout << "Nhap xuat xu: ";
            getline(cin >> ws, xuatXu);
            do{
                cout << "Nhap loai hang (co 3 loai: 1, 2, 3): ";
                cin >> loaiHang;
            } while(loaiHang < 1 || loaiHang > 3);
        }
        int getLoaiHang(){
            return loaiHang;
        }
        void xuat(){
            cout << "Ma hang: " << maHang << ", ten hang: " << tenHang
            << ", xuat xu: " << xuatXu << ", loai hang: " << loaiHang
            << ", so luong: " << soLuong;
        }
};

class DIENTU : public QLH{
    private:
        int tgbh;
    public:
        DIENTU(){
            tgbh = 0;
        }
        void nhap
}

int main() {
    
    return 0;
}
