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
            cout << "Nhap so luong: ";
            cin >> soLuong;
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
        void nhap(){
            QLH::nhap();
            cout << "Nhap thoi gian bao hanh: ";
            cin >> tgbh;
        }
        int getTGBH(){
            return tgbh;
        }
        void xuat(){
            QLH::xuat();
            cout << ", thoi gian bao hanh (thang): " << tgbh << endl;
        }
};

void maxTGBHL1(DIENTU dt[], int n){
    int maxTGBH = -1;
    for(int i = 0; i < n; i++){
        if(dt[i].getLoaiHang() == 1){
            if(maxTGBH == -1 || dt[i].getTGBH() > dt[maxTGBH].getTGBH())
            maxTGBH = i;
        }
    }
    if(maxTGBH == -1){
        cout << "Khong co hang loai 1!\n";
    }
    else{
        cout << "=> Hang dien tu co thoi gian bao hanh lau nhat:\n";
        dt[maxTGBH].xuat();
    }
}

int main() {
    
    int n;
    do{
        cout << "Nhap so luong n (1 < n < 100) = ";
        cin >> n;
    } while(n <= 1 || n >= 100);
    DIENTU dt[100];
    
    cout << "\n=================NHAP DU LIEU=================\n";
    for(int i = 0; i < n; i++){
        cout << "Nhap hang thu " << i + 1 << ":\n";
        dt[i].nhap();
    }
    cout << endl;
    
    cout << "\n=================XUAT DU LIEU=================\n";
    for(int i = 0; i < n; i++){
        cout << "Hang thu " << i + 1 << ": ";
        dt[i].xuat();
    }
    cout << endl;
    maxTGBHL1(dt, n);
    cout << endl;
    
    return 0;
}
