#include <bits/stdc++.h>
using namespace std;

class ThiSinh{
    private:
        string sbd = "";
        string ht = "";
        int namSinh = 0;
        string gioiTinh = "";
        double toan = 0.0;
        double ly= 0.0;
        double hoa= 0.0;
    public:
        friend istream& operator >> (istream& is, ThiSinh& ts){
            cout << "Nhap SBD: ";
            getline(is >> ws, ts.sbd);
            cout << "Nhap ho ten: ";
            getline(is >> ws, ts.ht);
            cout << "Nhap nam sinh: ";
            is >> ts.namSinh;
            cout << "Nhap gioi tinh: ";
            getline(is >> ws, ts.gioiTinh);
            cout << "Nhap diem toan, ly, hoa: ";
            is >> ts.toan >> ts.ly >> ts.hoa;
            return is;
        }
        friend ostream& operator << (ostream& os, const ThiSinh& ts){
            os << "SBD: " << ts.sbd << ", Ho ten: " << ts.ht
            << ", Nam sinh: " << ts.namSinh << ", Gioi tinh: "
            << ts.gioiTinh << ", Diem toan, li, hoa: " 
            << ts.toan << " " << ts.ly << " " << ts.hoa << " " << endl;
            return os;
        }
        string getSBD(){
            return sbd;
        }
};

class QLDS{
    private:
        vector<ThiSinh> ds;
    public:
        void them(ThiSinh ts){
            for(auto it = ds.begin(); it != ds.end(); ++it){
                if(it->getMa() == ts.getSBD()){
                    cout << "Thi sinh nay da co nen khong them!\n";
                    return;
                } 
            }
            ds.push_back(it);
        }
        void xoa(string ma){
            for(auto it = ds.begin(); it  != ds.end(); ++it){
                if(it->getSBD() == ma){
                    ds.erase(it);
                    return;
                } 
            }
            cout << "Khong tim thay thi sinh de xoa!\n";
        }
};

int main() {
    // freopen("input.txt", "r", stdin);
    // freopen("output.txt", "w", stdout);
    int a, b;
    cout << "Nhap a, b: ";
    cin >> a >> b;
    cout << "Tong = " << a + b << endl;
    return 0;
}
