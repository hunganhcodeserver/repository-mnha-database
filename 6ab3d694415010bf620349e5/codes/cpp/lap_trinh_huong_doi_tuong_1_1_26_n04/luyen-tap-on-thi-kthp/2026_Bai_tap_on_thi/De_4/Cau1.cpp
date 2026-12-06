#include <bits/stdc++.h>
using namespace std;

class Diem{
    private: //dat ten bien (dung o class khong dung ngoai class duoc)
        double x;
        double y;
    public:
        Diem(){
            x = 0.0;
            y = 0.0;
        }
        /*nhap binh thuong (khong toan tu) (nhap xuat y chang deu goi void don gian thoi)*/
        // void nhap(){
        //     cout << "Nhap x: ";
        //     cin >> x;
        //     cout << "Nhap y: ";
        //     cin >> y;
        // }
        /*nhap toan tu (khi nhap o int main chi can cin >> d[i]; thay vi d[i].nhap;)*/
        friend istream& operator >> (istream& is, Diem& d){
            cout << "Nhap x: ";
            is >> d.x;
            cout << "Nhap y: ";
            is >> d.y;
            return is;
        }
        /*xuat toan tu*/
        friend ostream& operator << (ostream& os, const Diem& d){
            os << "(" << d.x << "," << d.y << ")\n";
            return os;
        }
        // tinh khoang cach
        double getKC(){
            return sqrt(x*x+y*y);
        }
};

int main() {
    int n;
    do{
        cout << "Nhap n (1<=n<=100): ";
        cin >> n;
    } while(n < 1 || n > 100);
    Diem d[100];
    cout << "\n=================NHAP DU LIEU=================\n";
    for(int i = 0; i < n; i++){
        cout << "Diem thu " << i+1 << ":\n";
        /*toan tu*/
        cin >> d[i];
        /*phuong thuc binh thuong*/
        // d[i].nhap();
    }
    cout << endl;
    
    cout << "\n=================XUAT DU LIEU=================\n";
    for(int i = 0; i < n; i++){
        cout << "Diem thu " << i+1 << ":\n";
        /*toan tu*/
        cout << d[i];
        /*phuong thuc binh thuong*/
        // d[i].xuat();
    }
    cout << endl;
    
    cout << "\n=================XUAT DU LIEU KHOANG CACH DEN GOC TOA DO=================\n";
    double tongKC = 0;
    for(int i = 0; i < n; i++){
        cout << "Diem thu " << i+1 << " = " << d[i].getKC() << endl;
        // cout << d[i].getKC(); neu class public dung int, double, ...
        // d[i].xuat(); neu class public dung void 
        tongKC += d[i].getKC();
    }
    cout << "Tong khoang cach = " << tongKC << endl;
    cout << endl;
    
    /*xet 1 diem*/
    int minKC = 0; //int minKC = -1; neu xac dinh nhat dinh
    //vi xet tat ca nen khong dung bool con neu xep hay 
    //tim max min kieu xac dinh thi phai them bool check = false
    //bool check = false;
    for(int i = 1; i < n; i++){
        if(d[minKC].getKC()> d[i].getKC()){
            minKC = i;
            // bool = true;
        }
    }
    // if(!check){
    //     cout << "Khong co diem xac dinh de tim min!";
    // }
    /*xet nhieu diem (xet tu a[0] den a[n])*/
    // sort(a, a+n, [](Diem a, Diem b){
    //     return a.getKC() < b.getKC(); //xep tang dan (truoc < sau)
    //     // return a.getKC() > b.getKC(); //xep giam dan (truoc > sau)
    // });
    cout << "\n=================DIEM GAN TOA DO NHAT=================\n";
    cout << d[minKC];
    
    return 0;
}
