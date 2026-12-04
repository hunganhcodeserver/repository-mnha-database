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
}

// class Toado : public Diem{
//     private:
//         string tenDiem;
//     public:
        
// }

int main() {
    int n;
    cout << "Nhap so diem n (n <= 100) = ";
    cin >> n;
    if(n > 100){
        cout << "n vuot qua cho phep!\n";
        return 1;
    }
    return 0;
}
