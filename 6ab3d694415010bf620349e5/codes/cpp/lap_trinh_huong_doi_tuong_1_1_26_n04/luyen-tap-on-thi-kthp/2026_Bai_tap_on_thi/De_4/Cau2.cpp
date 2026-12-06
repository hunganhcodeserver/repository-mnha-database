#include <bits/stdc++.h>
using namespace std;

class Toado{
    private:
        double x;
        double y;
    public:
        Toado(){
            x = 0.0;
            y = 0.0;
        }
        void nhap(){
            cout << "Nhap hoanh do x = ";
            cin >> x;
            cout << "Nhap tung do y = ";
            cin >> y;
        }
        void xuat(){
            cout << "(" << x << ";" << y << ")";
        }
        double khoangCach(){
            return sqrt(x*x+y*y);
        }
};

class DiemMau : public Toado{
    private:
        int mau;
    public:
        DiemMau(){
            mau = 0;
        }
        void nhap(){
            Toado::nhap();
            do{
                cout << "Nhap diem mau (1: Do, 2: Vang, 3: Xanh): ";
                cin >> mau;
            } while(mau < 1 || mau > 3);
        }
        void xuat(){
            Toado::xuat();
            cout << ", mau: ";
            if(mau == 1){
                cout << "Do\n";
            }
            else if(mau == 2){
                cout << "Vang\n";
            }
            else if(mau == 3){
                cout << "Xanh\n";
            }
        }
        int getMau(){
            return mau;
        }
};

int main() {
    int n;
    do{
        cout << "Nhap n (1<=n<=100): ";
        cin >> n;
    } while(n < 1 || n > 100);
    DiemMau dm[100];
    
    cout << "\n==============NHAP DU LIEU==============\n";
    for(int i = 0; i < n; i++){
        cout << "Diem thu " << i+1 <<":\n";
        dm[i].nhap();
    }
    cout << endl;
    
    cout << "\n==============XUAT DU LIEU==============\n";
    for(int i = 0; i < n; i++){
        cout << "Diem thu " << i+1 <<":\n";
        dm[i].xuat();
    }
    cout << endl;
    
    int tongDiemMau1, tongDiemMau2, tongDiemMau3;
    tongDiemMau1 = tongDiemMau2 = tongDiemMau3 = 0;
    for(int i = 0; i < n; i++){
        if(dm[i].getMau() == 1) tongDiemMau1++;
        if(dm[i].getMau() == 2) tongDiemMau2++;
        if(dm[i].getMau() == 3) tongDiemMau3++;
    }
    cout << "\n==============THONG KE SO DIEM MAU==============\n";
    cout << "So diem mau do: " << tongDiemMau1 << " diem mau.\n";
    cout << "So diem mau vang: " << tongDiemMau2 << " diem mau.\n";
    cout << "So diem mau xanh: " << tongDiemMau3 << " diem mau.\n";
    cout << endl;
    
    int maxDiem = 0;
    for(int i = 1; i < n; i++){
        if(dm[maxDiem].khoangCach() < dm[i].khoangCach()){
            maxDiem = i;
        }
    }
    cout << "\n==============XUAT DU LIEU DIEM CO KHOANG CACH LON NHAT DEN GOC TOA DO==============\n";
    for(int i = 0; i < n; i++){
        if(dm[i].khoangCach() == dm[maxDiem].khoangCach()){
            dm[i].xuat();
        }
    }
    cout << endl;
    
    return 0;
}
