#include <bits/stdc++.h>
using namespace std;




class ThiSinh{
    private:
        string sbd;
        string ht;
        int ns;
        string gt;
        double toan, ly, hoa;
    public:
        ThiSinh(){
            sbd = ht = gt = "";
            ns = 0;
            toan = ly = hoa = 0.0;
        }
        
        string getSBD(){
            return sbd;
        }
        
        friend istream& operator >>(istream& is, ThiSinh& ts){
            cout << "Nhap SBD: " << endl;
            getline(is>>ws, ts.sbd);
            cout << "Nhap ho ten: " << endl;
            getline(is>>ws, ts.ht);
            cout << "Nhap nam sinh: " << endl;
            is >> ts.ns;
            cout << "Nhap gioi tinh: " << endl;
            getline(is>>ws, ts.gt);
            cout << "Nhap diem toan, ly, hoa: " << endl;
            is >> ts.toan >> ts.ly >> ts.hoa;
            return is;
        }
        
        friend ostream& operator <<(ostream& os, const ThiSinh& ts){
            os << "SBD: " << ts.sbd << ", Ho ten: " 
            << ts.ht << ", Nam sinh: " << ts.ns
            << ", Gioi tinh: " << ts.gt
            << ", Diem Toan: " << ts.toan << ", Diem Ly: " << ts.ly 
            << ", Diem Hoa: " << ts.hoa;
            return os;
        }
};

class QLDSTS{
    private:
        list<ThiSinh> ds;
    public:
        // Them thi sinh
        void them(ThiSinh ts){
            ds.push_back(ts);
        }
        
        void xoa(string sbd){
            for(auto it = ds.begin(); it != ds.end(); it++){
                if(it->getSBD() == sbd){
                    ds.erase(it);
                    return;
                }
            }
            cout << "Khong tim thay" << endl;
        }
        
        void in(){
            for(ThiSinh a : ds){
                cout << a << endl;
            }
        }
        
        //timKiemTuanTu
        int timKiem(string sbd){
            int i = 0;
            for(ThiSinh a : ds){
                if(a.getSBD() == sbd){
                    return i;
                }
                i++;
            }
            return -1;
        }
};

int main() {
    QLDSTS ds;
    ThiSinh ts;
    
    int n;
    cout << "Nhap so luong thi sinh: ";
    cin >> n;
    cout << endl;
    
    //nhap ds
    for(int i = 0; i < n; i++){
        cout << "Nhap thi sinh thu " << i+1 << ":\n";
        cin >> ts;
        ds.them(ts);
    }
    
    //in ds
    cout << "\n=====DANH SACH THI SINH=====\n";
    ds.in();
    cout << endl;
    
    //tim kiem
    string sbd;
    cout << "\nNhap SBD can tim: ";
    getline(cin >> ws, sbd);
    int kq = ds.timKiem(sbd);
    if(kq != -1){
        cout << "Tim thay thi sinh tai vi tri " << kq+1 << "!\n";
    }
    else{
        cout << "Khong tim thay thi sinh!\n";
    }
    cout << endl;
    
    //xoa bang sbd
    cout << "Nhap SBD can xoa: ";
    getline(cin >> ws, sbd);
    ds.xoa(sbd);
    cout << "\n=====DANH SACH SAU KHI XOA=====\n";
    ds.in();
    
    return 0;
}
