#include <bits/stdc++.h>
using namespace std;

class Laptop{
    private:
        string ma = "";
        string hang = "";
        string ten = "";
        string cauHinh = "";
        double gia = 0.0;
        int sl = 0;
    public:
        friend istream& operator >> (istream& is, Laptop& lt){
            cout << "Nhap ma: "; getline(is >> ws, ma);
            cout << "Nhap hang: "; getline(is >> ws, hang);
            cout << "Nhap ten: "; getline(is >> ws, ten);
            cout << "Nhap cau hinh: "; getline(is >> ws, cauHinh);
            cout << "Nhap gia: "; is >> gia;
            cout << "Nhap so luong: "; is >> sl;
            return is;
        }
        friend ostream& operator << (ostream& os, const Laptop& lt){
            os << "Ma: " << ma << ", hang: " << hang << ", ten: " << ten
            << ", cau hinh: " << cauHinh << ", gia: " << gia << ", soluong: " << sl << endl;
            return os;
        }
        string getMaMay(){
            return ma;
        }
        string getGia(){
            return gia;
        }
};

class QLDS{
    private:
        vector<lapTop> ds;
    public:
        void them(lapTop lt){
            for(int i = 0; i < ds.size(); i++){
                if(ds[i].getMa == lt.getMa()){
                    cout << "May da ton tai!\n";
                    return ;
                }
            }
            ds.push_back(lt);
        }
        
        double tinhTong(){
            double s = 0.0;
            for(int i = 0; i < ds.size(); i++){
                tong += ds[i].getMa();
            }
            return s;
        }
        
        void in(){
            for(lapTop a : ds){
                cout << a << endl;
            }
        }
        
        int timKiem(string ma){
            int l = 0;
            int r = (int)ds.size()-1;
            while(l <= r){
                int mid = (l+r)/2;
                if(ds[mid].getMa() == mid){
                    return mid;
                }
                if(ds[mid].getMa() < mid){
                    l = mid + 1;
                }
                else{
                    r = mid - 1;
                }
            }
            return -1;
        }
}

int main() {
    // freopen("input.txt", "r", stdin);
    // freopen("output.txt", "w", stdout);
    int a, b;
    cout << "Nhap a, b: ";
    cin >> a >> b;
    cout << "Tong = " << a + b << endl;
    return 0;
}
