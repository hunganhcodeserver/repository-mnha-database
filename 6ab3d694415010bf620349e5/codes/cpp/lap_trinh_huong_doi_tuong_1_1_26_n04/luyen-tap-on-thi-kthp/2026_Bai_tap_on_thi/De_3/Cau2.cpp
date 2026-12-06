#include <bits/stdc++.h>
using namespace std;


class MatHang{
    private:
        string maHang, tenHang, nsx;
        int soLuong;
        double donGia;
    public:
        MatHang(){
            maHang = tenHang = nsx = "";
            soLuong = 0;
            donGia = 0.0;
        }
        void nhap(){
            cout << "Nhap ma hang: ";
            getline(cin >> ws, maHang);
            cout << "Nhap ten hang: ";
            getline(cin >> ws, tenHang);
            cout << "Nhap nha san xuat: ";
            getline(cin >> ws, nsx);
            cout << "Nhap so luong: ";
            cin >> soLuong;
            cout << "Nhap don gia: ";
            cin >> donGia;
        }
        void xuat(){
            cout << "Ma hang: " << maHang
            << ", ten hang: " << tenHang
            << ", nha san xuat: " << nsx
            << ", so luong: " << soLuong
            << ", don gia: " << donGia;
        }
        int getSL(){
            return soLuong;
        }
        double getDG(){
            return donGia;
        }
};

class MayTinh : public MatHang{
    private:
        string loaiCPU;
        string HDH;
        double trongLuong;
    public:
        void nhap(){
            MatHang::nhap();
            cout << "Nhap loai CPU: ";
            cin >> loaiCPU;
            cout << "Nhap he dieu hanh: ";
            cin >> HDH;
            cout << "Nhap trong luong: ";
            cin >> trongLuong;
        }
        void xuat(){
            MatHang::xuat();
            cout << ", loai CPU: "<< loaiCPU;
            << ", he dieu hanh: " << HDH
            << ", trong luong: " << trongLuong;
        }
};

int main() {
    // freopen("input.txt", "r", stdin);
    // freopen("output.txt", "w", stdout);
    int a, b;
    cout << "Nhap a, b: ";
    cin >> a >> b;
    cout << "Tong = " << a + b << endl;
    return 0;
}
