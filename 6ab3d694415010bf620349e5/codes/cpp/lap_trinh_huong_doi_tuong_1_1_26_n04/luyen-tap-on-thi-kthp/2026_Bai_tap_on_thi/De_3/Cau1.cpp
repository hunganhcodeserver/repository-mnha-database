#include <bits/stdc++.h>
using namespace std;

class DaThuc{
    private:
        int bac;
        double heSo[100];
    public:
        DaThuc(){
            bac = 0;
            for(int i = 0; i < 100; i++) heSo[i] = 0.0;
        }
        void nhap(){
            do{
                cout << "Vui long nhap ba (0 <= bac < 100): ";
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
};

int main() {
    int n;
    do{
        cout << "Nhap n (1<=n<=100): ";
        cin >> n;
    } while(n < 1 || n > 100);
    DaThuc dt[100];
    
    cout <<"\n================NHAP DU LIEU================\n";
    for(int i = 0; i < n; i++){
        cout << "Ham thu " << i+1 <<":\n";
        dt[i].nhap();
    }
    cout << endl;
    
    cout <<"\n================XUAT DU LIEU================\n";
    for(int i = 0; i < n; i++){
        cout << "Ham thu " << i+1 <<":\n";
        dt[i].xuat();
    }
    cout << endl;
    
    return 0;
}
