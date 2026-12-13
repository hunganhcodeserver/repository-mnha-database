#include <bits/stdc++.h>
using namespace std;

class Diem{
    private:
        double x;
        double y;
    public:
        Diem(){
            x = 0.0;
            y = 0.0;
        }
        
        void nhap(){
            cout << "Nhap x = ";
            cin >> x;
            cout << "Nhap y = ";
            cin >> y;
        }
        
        void xuat(){
            cout << "(" << x << ", " << y << ")";
        }
        
        double kcTrucTung(){
            return abs(x);
        }
        
        double getX(){
            return x;
        }
};

class ToaDo : public Diem{
    private:
        char ten;
        // string tenDiem; //nhieu ki tu
    public:
        void nhap(){
            cout << "Nhap ten diem (1 ky tu): ";
            cin >> ten; //1 ky tu
            // getline(cin >> ws, ten); //nhieu ky tu
            Diem::nhap();
        }
        
        void xuat(){
            cout << endl;
            cout << "Diem " << ten;
            Diem::xuat();
        }
};

int main() {
    
    int n;
    cout << "Nhap so diem n (n <= 100) = ";
    cin >> n;
    if(n < 0 || n > 100){
        cout << "n vuot qua cho phep!\n";
        return 1;
    }
    cout << endl;
    
    ToaDo a[100];
    
    for(int i = 0; i < n; i++){
        cout << "Nhap diem thu " << i + 1 << ":\n";
        a[i].nhap();
    }
    
    cout << "\n\n==========BAN DAU==========";
    for(int i = 0; i < n; i++){
        a[i].xuat();
    }
    
    //xep tang dan
    sort(a, a+n, [](ToaDo x, ToaDo y) {return x.kcTrucTung() < y.kcTrucTung();});
    
    cout << "\n\n==========SAU KHI XEP TANG DAN==========";
    for(int i = 0; i < n; i++){
        a[i].xuat();
    }
    
    //xep giam dan
    sort(a, a+n, [](ToaDo x, ToaDo y) {return x.kcTrucTung() > y.kcTrucTung();});
    
    cout << "\n\n==========SAU KHI XEP GIAM DAN==========";
    for(int i = 0; i < n; i++){
        a[i].xuat();
    }
    
    cout << "\n\n==========CAC DIEM CAT TRUC TUNG==========";
    for(int i = 0; i < n; i++){
        if(a[i].getX() == 0){
            a[i].xuat();
        }
    }
    
    return 0;
}
