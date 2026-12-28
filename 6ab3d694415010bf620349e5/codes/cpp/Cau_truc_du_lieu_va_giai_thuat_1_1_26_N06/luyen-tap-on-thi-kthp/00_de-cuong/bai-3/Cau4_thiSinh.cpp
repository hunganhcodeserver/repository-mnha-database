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
        string getSBD() const{
            return sbd;
        }
};

class QLDS{
    private:
        list<ThiSinh> ds;
    public:
        void them(ThiSinh ts){
            for(auto it = ds.begin(); it != ds.end(); ++it){
                if(it->getSBD() == ts.getSBD()){
                    cout << "Thi sinh nay da co nen khong them!\n";
                    return;
                } 
            }
            ds.push_back(ts);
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
        void in(){
            for(auto it = ds.begin(); it != ds.end(); ++it){
                cout << *it << endl;
            }
        }
        void timKiem(){
            string maTK;
            cout << "Nhap SBD can tim kiem: ";
            getline(cin >> ws, maTK);
            int viTri = timKiemTuanTu(maTK);
            if(viTri == -1){
                cout << "Khong tim duoc thi sinh day!\n";
                return;
            }
            auto it = ds.begin();
            for(int i = 0; i < viTri; i++){
                ++it;
            }
            cout << "Info thi sinh tim duoc:\n" << *it;
        }
        int timKiemTuanTu(string maTK){
            int i = 0;
            for(auto it = ds.begin(); it != ds.end(); ++it, ++i){
                if(it->getSBD() == maTK){
                   return i;
                }
            }
            return -1;
        }
};




//======================INT MAIN TEST======================
int main() {
    QLDS qlds;
    int n;
    cout << "Nhap so luong thi sinh: ";
    cin >> n;
    for(int i = 0; i < n; i++){
        ThiSinh ts;
        cout << "\nNhap thi sinh thu " << i + 1 << ":\n";
        cin >> ts;
        qlds.them(ts);
    }
    cout << "\n===== DANH SACH THI SINH =====\n";
    qlds.in();
    cout << "\n===== TIM KIEM THI SINH =====\n";
    qlds.timKiem();
    cout << "\n===== XOA THI SINH =====\n";
    string ma;
    cout << "Nhap SBD can xoa: ";
    getline(cin >> ws, ma);
    qlds.xoa(ma);
    cout << "\n===== DANH SACH SAU KHI XOA =====\n";
    qlds.in();
    return 0;
}





