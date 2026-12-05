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
            cout << "Ten hang" << tenHang
            << ", hang san xuat: " << hangSX
            << ", thoi gian bao hanh: " << tgbh
            << ", don gia: " << donGia;
        }
        double getDonGia(){
            return donGia;
        }
}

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
    // freopen("input.txt", "r", stdin);
    // freopen("output.txt", "w", stdout);
    int a, b;
    cout << "Nhap a, b: ";
    cin >> a >> b;
    cout << "Tong = " << a + b << endl;
    return 0;
}
