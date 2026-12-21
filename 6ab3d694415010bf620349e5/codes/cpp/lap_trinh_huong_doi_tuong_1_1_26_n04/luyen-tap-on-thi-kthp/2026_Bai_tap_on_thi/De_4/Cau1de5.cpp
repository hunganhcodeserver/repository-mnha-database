#include <bits/stdc++.h>
using namespace std;

class DaThuc{
    private:
        int bac;
        double heSo[100];
    public:
        //co tham so
        DaThuc(int n, double heSo[]){
            this->bac = n;
            for(int i = 0; i < 100; i++) this->heSo[i] = 0;
            for(int i = 0; i <= bac; i++) this->heSo[i] = heSo[i];
        }
        //khong tham so
        DaThuc(){
            bac = 0;
            for(int i = 0; i < 100; i++) heSo[i] = 0;
        }
        void nhap(){
            do{
                cout << "Nhap bac (1<=bac<=99): ";
                cin >> bac;
            } while(bac < 1 || bac > 99);
            cout << "Nhap he so:\n";
            for(int i = 0; i <= bac; i++){
                cout << "He so thu " << i+1 << ": ";
                cin >> heSo[i];
            }
        }
        void xuat(){
            for(int i = bac; i >= 0; i--){
                cout << heSo[i] << "*x^" << i;
                if(i > 0 && heSo[i-1] >= 0) cout << "+";
            }
            cout << endl;
        }
        double tinhGiaTri(double d){
            double s = 0.0;
            for(int i = 0; i <= bac; i++){
                s += heSo[i] * pow(d, i);
            }
            return s;
        }
};

int main() {
    double a[] = {4,5,6,8,3,6};
    DaThuc dt1(5, a);
    DaThuc dt2;
    
    cout << "\n================NHAP DU LIEU================\n";
    dt2.nhap();
    cout << endl;
    
    cout << "\n================XUAT DU LIEU================\n";
    cout << "Ham 1 = ";
    dt1.xuat();
    cout << "Ham 2 = ";
    dt2.xuat();
    cout << endl;
    
    cout << "\n================TINH GIA TRI CUA DA THUC================\n";
    double d;
    cout << "Nhap d = ";
    cin >> d;
    cout << "Ham 1 tai d = " << d << " = " << dt1.tinhGiaTri(d) << endl;
    cout << "Ham 2 tai d = " << d << " = " << dt2.tinhGiaTri(d) << endl;
    cout << endl;
    
    return 0;
}
