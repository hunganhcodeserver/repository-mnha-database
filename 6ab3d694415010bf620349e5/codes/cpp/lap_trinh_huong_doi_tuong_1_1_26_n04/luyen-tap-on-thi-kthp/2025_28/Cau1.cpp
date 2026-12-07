#include <bits/stdc++.h>
using namespace std;

class ThanhVien{
    private:
        string hoTen, sdt;
        int tuoi, namKetNap;
    public:
        ThanhVien(){
            hoTen = sdt = "";
            tuoi = namKetNap = 0;
        }
        void nhap(){
            cout << "Nhap ho ten: ";
            getline(cin >> ws, hoTen);
            cout << "Nhap so dien thoai: ";
            cin >> sdt;
            cout << "Nhap tuoi: ";
            cin >> tuoi;
            cout << "Nhap nam ket nap: ";
            cin >> namKetNap;
        }
        int getNamKetNap(){
            return namKetNap;
        }
        int getTuoi(){
            return tuoi;
        }
        void xuat(){
            cout << "Ho ten: " << hoTen 
            << ", so dien thoai: " << sdt
            << ", tuoi: " << tuoi 
            << ", nam ket nap: " << namKetNap << endl;
        }
};

void tvMinTuoi(ThanhVien tv[], int n){
    int minTuoi = 0;
    for(int i = 1; i < n; i++){
        if(tv[i].getTuoi() < tv[minTuoi].getTuoi()){
            minTuoi = i;
        }
    }
    tv[minTuoi].xuat();
}

int main() {
    
    int n;
    do{
        cout << "Nhap n (1 < n < 100): ";
        cin >> n;
    } while(n <= 1 || n >= 100);
    ThanhVien tv[100];
    
    cout << "\n============NHAP DU LIEU============\n";
    for(int i = 0; i < n; i++){
        cout << "Thanh vien thu " << i+1 << ":\n";
        tv[i].nhap();
    }
    cout << endl;
    
    cout << "\n============XUAT DU LIEU (Truoc khi xep giam dan cua nam ket nap)============\n";
    for(int i = 0; i < n; i++){
        cout << "Thanh vien thu " << i+1 << ":\n";
        tv[i].xuat();
    }
    cout << endl;
    
    sort(tv, tv + n, [](ThanhVien a, ThanhVien b){
        return a.getNamKetNap() > b.getNamKetNap();
    });
    
    cout << "\n============XUAT DU LIEU (Sau khi xep giam dan cua nam ket nap)============\n";
    for(int i = 0; i < n; i++){
        cout << "Thanh vien thu " << i+1 << ":\n";
        tv[i].xuat();
    }
    cout << endl;
    
    cout << "Thanh vien tre nhat cua doi la:\n";
    tvMinTuoi(tv, n);
    cout << endl;
    
    return 0;
}
