#include<bits/stdc++.h>

using namespace std;

class XeMay{
	private:
		string bien = "";
		string chuXe = "";
		string nhan = "";
		int nsx = 0;
	public:
		friend istream& operator >> (istream& is, XeMay& xm){
			cout << "Nhap bien kiem soat: ";
			getline(is >> ws, xm.bien);
			//Sai: is >> xm.bien;
			cout << "Nhap chu xe: ";
			getline(is >> ws, xm.chuXe);
			//Sai: is >> xm.chuXe;
			cout << "Nhap nhan hieu: ";
			getline(is >> ws, xm.nhan);
			//Sai: is >> xm.nhan;
			cout << "Nhap nam san xuat: ";
			is >> xm.nsx;
			return is;
		}
		friend ostream& operator << (ostream& os, const XeMay& xm){
			os << "BKS: " << xm.bien << ", chu: " << xm.chuXe 
			<< ", nhan hieu: " << xm.nhan << ", nsx: " << xm.nsx << endl;
			return os;
		}
		string getBKS() const{
			return bien;
		}
};

class QLDS{
	private:
		vector<XeMay> ds;
	public:
		void them(XeMay xm){
			ds.push_back(xm);
		}
		
		void xoa(string bien){
			int viTri = timKiemNhiPhan(bien);
			if(viTri == -1){
				cout << "Khong tim thay";
				return;
			}
			ds.erase(ds.begin()+viTri);
			//ds.erase(): xoa phan tu
			//ds.begin(): vi tri dau (ds[0])
			//ds.begin()+viTri: vi tri thu viTri (ds[viTri])
			//ds.size(): so phan tu = n
		}
		void in(){
			for(XeMay xm : ds){
				cout << xm << endl;
			}
		}
		void sapXep(){
		    sort(ds.begin(), ds.end(), [](XeMay a, XeMay b){
		        return a.getBKS() < b.getBKS();
		    });
		}
		int timKiemNhiPhan(string bien){
			int l = 0;
			int r = (int)ds.size()-1;
			while(l<=r){
				int mid = (l+r)/2;
				if(ds[mid].getBKS() == bien){
					return mid;
				}
				if(ds[mid].getBKS() < bien){
					l = mid + 1;
				}
				else{
					r = mid - 1;
				}
			}
			return -1;
		}
};


//=====================INT MAIN TEST=====================
int main(){
    QLDS xm;
    XeMay x;
    int n;
    cout << "Nhap so luong xe may: ";
    cin >> n;
    for(int i = 0; i < n; i++){
        cout << "\nNhap xe may thu " << i+1 << ":\n";
        cin >> x;
        xm.them(x);
    }
    cout << "\n===== DANH SACH XE MAY =====\n";
    xm.in();
    xm.sapXep();
    cout << "\n===== DANH SACH SAU SAP XEP =====\n";
    xm.in();
    string bien;
    cout << "\nNhap BKS can tim: ";
    getline(cin >> ws, bien);
    int vt = xm.timKiemNhiPhan(bien);
    if(vt == -1)
        cout << "Khong tim thay!\n";
    else
        cout << "Tim thay tai vi tri: " << vt << endl;
    cout << "\nNhap BKS can xoa: ";
    getline(cin >> ws, bien);
    xm.xoa(bien);
    cout << "\n===== DANH SACH SAU KHI XOA =====\n";
    xm.in();
    return 0;
}