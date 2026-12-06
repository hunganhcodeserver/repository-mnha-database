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
            getline(cin >> ws, loaiCPU);
            int idHDH;
            do{
                cout << "Nhap id he dieu hanh (1: Windows, 2: Lunix, 3: Mac): ";
                cin >> idHDH;
                if(idHDH == 1){
                    HDH = "Windows";
                }
                else if(idHDH == 2){
                    HDH = "Lunix";
                }
                else if(idHDH == 3){
                    HDH = "Mac";
                }
            } while(idHDH < 1 || idHDH > 3);
            cout << "Nhap trong luong: ";
            cin >> trongLuong;
        }
        void xuat(){
            MatHang::xuat();
            cout << ", loai CPU: "<< loaiCPU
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
        if(mt[i].getSL() == 0){
            cout << "May tinh thu " << i+1 << ":\n";
            mt[i].xuat();
        }
    }
    
    int idMax = 0;
    for(int i = 1; i < n; i++){
        if(mt[idMax].getDG < mt[i].getDG && mt[i].getHDH() == "Windows") idMax = i;
    }
    cout << "\n==============XUAT DANH SACH WINDOWS GIA CAO NHAT==============\n";
    mt[idMax].xuat();
    
    return 0;
}
