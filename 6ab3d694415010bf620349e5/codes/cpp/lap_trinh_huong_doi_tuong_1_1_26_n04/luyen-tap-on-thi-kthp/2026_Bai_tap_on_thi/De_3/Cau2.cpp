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
        MayTinh(){
            loaiCPU = HDH = "";
            trongLuong = 0.0;
        }
        void nhap(){
            MatHang::nhap();
            cout << "Nhap loai CPU: ";
            cin >> loaiCPU;
            getline(cin >> ws, loaiCPU);
            cout << "Nhap he dieu hanh: ";
            getline(cin >> ws, HDH);
            cout << "Nhap trong luong: ";
            cin >> trongLuong;
        }
        void xuat(){
            MatHang::xuat();
            cout << ", loai CPU: "<< loaiCPU;
            << ", he dieu hanh: " << HDH
            << ", trong luong: " << trongLuong;
        }
        string getHDH(){
            return HDH;
        }
};

int main() {
    int n;
    do{
        cout << "Nhap n (1<=n<=100): ";
        cin >> n;
    } while(n < 1 || n > 100);
    MayTinh mt[100];
    
    cout << "\n==============NHAP DANH SACH==============\n";
    for(int i = 0; i < n; i++){
        cout << "May tinh thu " << i+1 << ":\n";
        mt[i].nhap();
    }
    
    cout << "\n==============XUAT DANH SACH MAY TINH HET HANG==============\n";
    for(int i = 0; i < n; i++){
        if(mt[i].soLuong() == 0){
            cout << "May tinh thu " << i+1 << ":\n";
            mt[i].nhap();
        }
    }
    
    return 0;
}
