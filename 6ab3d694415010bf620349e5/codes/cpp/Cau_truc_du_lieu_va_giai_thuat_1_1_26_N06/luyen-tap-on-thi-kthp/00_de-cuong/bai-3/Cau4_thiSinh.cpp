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
