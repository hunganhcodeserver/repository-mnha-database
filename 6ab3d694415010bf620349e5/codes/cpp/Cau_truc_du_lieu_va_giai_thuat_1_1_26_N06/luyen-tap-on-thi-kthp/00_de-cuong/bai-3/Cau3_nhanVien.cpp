#include <bits/stdc++.h>
using namespace std;

class NhanVien{
    private:
        string ma = "";
        string ht = "";
        int namSinh = "";
        double luong = "";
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
            int viTri = timKiemNhiPhan;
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
            int right = (int)ds.size-1;
            while(left<=right){
                int mid = (left+right)/2;
                if(ds[mid].getMSV == ma){
                    return mid;
                }
                if(ds[mid].getMSV > ma){
                    right = mid - 1;
                }
                else{
                    left = mid + 1;
                }
            }
            return -1;
        }
        
        int timKiemTuanTu(string ma){
            for(int i = 0; i < (int)ds.size()-1; i++){
                if(ds[i].getMSV() == ma){
                    return i;
                }
            }
            return -1;
        }
};

int main(){
    QLDSSV nv;
}

