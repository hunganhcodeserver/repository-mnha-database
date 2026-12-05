#include <bits/stdc++.h>
using namespace std;

class PS{
    private:
        int tu;
        int mau;
    public:
        PS(){
            tu = 0;
            mau = 1;
        }
        void rutGon(){
            int uc = gcd(abs(tu), abs(mau));
            if(uc != 0){
                tu /= uc;
                mau /= uc;
            }
            if(mau < 0){
                tu = -tu;
                mau = -mau;
            }
        }
        friend istream& operator >> (istream& is, PS& ps){
            cout << "Nhap tu so = ";
            is >> ps.tu;
            cout << "Nhap mau so = ";
            is >> ps.mau;
            if(ps.mau == 0){
                cout << "Loi: Mau so phai khac 0!\n";
                exit(1);
                return is;
            }
            ps.rutGon();
            return is;
        }
        friend ostream& operator << (ostream& os, const PS& ps){
            os << ps.tu << "/" << ps.mau;
            return os;
        }
        friend PS operator + (const PS& p1, const PS& p2){
            PS p3;
            p3.tu = p1.tu * p2.mau + p2.tu * p1.mau;
            p3.mau = p1.mau * p2.mau;
            p3.rutGon();
            return p3;
        }
};

int main(){
    PS p1,p2,p3;
    
    cout << "\n===========NHAP DU LIEU===========\n";
    cout << "Nhap du lieu p1:\n";
    cin >> p1;
    cout << "Nhap du lieu p2:\n";
    cin >> p2;
    cout << endl;
    
    cout << "\n===========XUAT DU LIEU===========\n";
    cout << "p1 = " << p1 << endl;
    cout << "p2 = " << p2 << endl;
    p3 = p1 + p2;
    cout << "p3 = p1 + p2 = " << p3 << endl;
    cout << endl;
    return 0;
}