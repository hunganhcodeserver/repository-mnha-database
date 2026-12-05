#include <bits/stdc++.h>
using namespace std;

class PhanSo{
    private:
        double tu;
        double mau;
    public:
        PhanSo(){
            tu = mau = 0.0;
        }
        void rutGon(PhanSo& ps){
            double uc = gcd(abs(ps.tu),abs(ps.mau));
            ps.tu /= uc;
            ps.mau /= uc;
            if(ps.mau < 0){
                ps.tu = -ps.tu;
                ps.mau = -ps.mau;
            }
        }
        friend istream& operator >> (istream& is, PhanSo& ps){
            cout << "Nhap tu so = ";
            is >> ps.tu;
            cout << "Nhap mau so = ";
            is >> ps.mau;
            if(ps.mau == 0 && ps.tu != 0){
                cout << "Loi phan so, tu dong thoat chuong trinh!\n";
                return 1;
            }
            rutGon(ps);
            return is;
        }
        friend ostream& operator << (ostream& os, const PhanSo& ps){
            os << "Phan so = " << ps.tu << "/" << ps.mau << endl;
            return os;
        }
        friend PhanSo operator+(const PhanSo& p1, const PhanSo& p2){
            DaThuc p3;
            p3.tu = p1.tu + p2.tu;
            p3.mau = p1.mau + p2.mau;
            rutGon(ps);
            return p3;
        }
};
