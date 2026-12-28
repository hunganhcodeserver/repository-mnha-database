
#include <bits/stdc++.h>
using namespace std;

class NhanVien{
    private:
        string ma = "";
        string ht = "";
        int namSinh = 0;
        double luong = 0.0;

    public:
        friend istream& operator >> (istream& is, NhanVien& nv){
            cout << "Nhap ma: ";
            getline(is >> ws, nv.ma);
            cout << "Nhap ho ten: ";
            getline(is >> ws, nv.ht);
            cout << "Nhap nam sinh: ";
            is >> nv.namSinh;
            cout << "Nhap luong: ";
            is >> nv.luong;
            return is;
        }

        friend ostream& operator << (ostream& os, const NhanVien& nv){
            os << "Ma: " << nv.ma << ", ho ten: " << nv.ht
               << ", nam sinh: " << nv.namSinh
               << ", luong: " << nv.luong << endl;
            return os;
        }

        string getMa(){
            return ma;
        }
};

class QLDSSV{
    private:
        list<NhanVien> ds;

    public:
        // Them nhan vien
        void them(NhanVien nv){
            ds.push_back(nv);
        }

        // In danh sach
        void in(){
            for(NhanVien nv : ds){
                cout << nv;
            }
        }

        // Tim kiem tuan tu
        int timKiemTuanTu(string ma){
            int i = 0;
            for(NhanVien nv : ds){
                if(nv.getMa() == ma){
                    return i;
                }
                i++;
            }
            return -1;
        }

        // Xoa nhan vien theo ma
        void xoa(string ma){
            for(auto it = ds.begin(); it != ds.end(); ++it){
                if(it->getMa() == ma){
                    ds.erase(it);
                    cout << "Da xoa thanh cong!\n";
                    return;
                }
            }
            cout << "Khong tim thay!\n";
        }
};

//============== INT MAIN TEST ==============
int main(){
    QLDSSV nv;
    NhanVien x;
    int n;
    cout << "Nhap so luong nhan vien: ";
    cin >> n;
    for(int i = 0; i < n; i++){
        cout << "\nNhap nhan vien thu " << i+1 << ":\n";
        cin >> x;
        nv.them(x);
    }
    // In danh sach
    cout << "\n===== DANH SACH NHAN VIEN =====\n";
    nv.in();
    string ma;
    // Tim kiem tuan tu
    cout << "\nNhap ma can tim: ";
    getline(cin >> ws, ma);
    int vt = nv.timKiemTuanTu(ma);
    if(vt == -1)
        cout << "Khong tim thay!\n";
    else
        cout << "Tim thay tai vi tri: " << vt << endl;
    // Xoa nhan vien
    cout << "\nNhap ma can xoa: ";
    getline(cin >> ws, ma);
    nv.xoa(ma);
    // In danh sach sau khi xoa
    cout << "\n===== DANH SACH SAU KHI XOA =====\n";
    nv.in();

    return 0;
}
