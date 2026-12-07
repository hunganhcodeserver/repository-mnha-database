#include <bits/stdc++.h>
using namespace std;

class DaThuc{
    private:
        int bac;
        double heSo[100];
    public:
        //ham tao co tham so
        DaThuc(int bac, double heSo[]){
            this->bac = bac;
            for(int i = 0; i < 100; i++) this->heSo[i] = 0.0;
            for(int i = 0; i <= bac; i++) this->heSo[i] = heSo[i];
        }
        //ham tao khong tham so
        DaThuc(){
            bac = 0;
            for(int i = 0; i < 100; i++) heSo[i] = 0.0;
        }
        void nhap(){
            do{
                cout << "Vui long nhap bac (0 <= bac < 100): ";
                cin >> bac;
            } while(bac < 0 || bac >= 100);
            for(int i = 0; i <= bac; i++){
                cout << "Nhap he so thu " << i << ":\n";
                cin >> heSo[i];
            }
        }
        void xuat(){
            for(int i = bac; i >= 0; i--){
                cout << heSo[i] << "x^" << i;
                if(i > 0 && heSo[i-1] >= 0){
                    cout << "+";
                }
            }
            cout << endl;
        }
        double giaTriHam(double d){
            double s = 0.0;
            for(int i = 0; i <= bac; i++){
                s += pow(d, i)*heSo[i];
            }
            return s;
        }
};

int main() {
    double a[] = {5, -2, 3, 4};
    DaThuc dt1(3, a);
    DaThuc dt2;
    
    cout <<"\n================NHAP DU LIEU================\n";
    cout << "Ham thu 2:\n";
    dt2.nhap();
    cout << endl;
    
    cout <<"\n================XUAT DU LIEU================\n";
    cout << "Ham 1 = ";
    dt1.xuat();
    cout << "Ham 2 = ";
    dt2.xuat();
    cout << endl;
    
    cout <<"\n================TINH GIA TRI================\n";
    double d;
    cout << "Nhap d = ";
    cin >> d;
    cout << "=> Cac gia tri cua cac ham tai d = " << d << ":\n";
    cout << "Ham 1 = " << dt1.giaTriHam(d) << endl;
    cout << "Ham 2 = " << dt2.giaTriHam(d) << endl;
    cout << endl;
    
    return 0;
}
