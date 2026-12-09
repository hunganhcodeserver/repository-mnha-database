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
            << ", nam sinh: " << nv.namSinh << ", luong: " << nv.luong << endl;
            return os;
        }
        string getMSV(){
            return ma;
        }
};

class QLDSSV{
    private:
        vector<NhanVien> ds;
    public:
        void them(NhanVien nv){
            ds.push_back(nv);
        }
        void xoa(string ma){
            int viTri = timKiemNhiPhan(ma);
            if(viTri == -1){
                cout << "Khong tim thay!\n";
                return;
            }
            ds.erase(ds.begin()+viTri);
        }
        void in(){
            for(NhanVien nv : ds){
                cout << nv << endl;
            }
        }
        int timKiemNhiPhan(string ma){
            int left = 0;
            int right = (int)ds.size()-1;
            while(left<=right){
                int mid = (left+right)/2;
                if(ds[mid].getMSV() == ma){
                    return mid;
                }
                if(ds[mid].getMSV() > ma){
                    right = mid - 1;
                }
                else{
                    left = mid + 1;
                }
            }
            return -1;
        }
        
        int timKiemTuanTu(string ma){
            for(int i = 0; i < (int)ds.size(); i++){
                if(ds[i].getMSV() == ma){
                    return i;
                }
            }
            return -1;
        }
        
        //==============them de test==============
        void sapXep(){
            sort(ds.begin(), ds.end(), [](NhanVien a, NhanVien b){
                return a.getMSV() < b.getMSV();
            });
        }
};

//==============INT MAIN TEST==============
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

    cout << "\n===== DANH SACH NHAN VIEN =====\n";
    nv.in();

    // Sap xep danh sach tang dan theo ma
    nv.sapXep();

    string ma;

    // Tim kiem tuan tu
    cout << "\nNhap ma can tim (tuan tu): ";
    getline(cin >> ws, ma);

    int vt1 = nv.timKiemTuanTu(ma);

    if(vt1 == -1)
        cout << "Khong tim thay!\n";
    else
        cout << "Tim thay tai vi tri: " << vt1 << endl;

    // Tim kiem nhi phan
    cout << "\nNhap ma can tim (nhi phan): ";
    getline(cin >> ws, ma);

    int vt2 = nv.timKiemNhiPhan(ma);

    if(vt2 == -1)
        cout << "Khong tim thay!\n";
    else
        cout << "Tim thay tai vi tri: " << vt2 << endl;

    // Xoa
    cout << "\nNhap ma can xoa: ";
    getline(cin >> ws, ma);

    nv.xoa(ma);

    cout << "\n===== DANH SACH SAU KHI XOA =====\n";
    nv.in();

    return 0;
}

