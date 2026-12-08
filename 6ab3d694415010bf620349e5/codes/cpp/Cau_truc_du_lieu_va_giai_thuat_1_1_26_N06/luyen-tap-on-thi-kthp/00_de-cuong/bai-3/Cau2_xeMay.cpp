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
			is >> xm.bien;
			cout << "Nhap chu xe: ";
			is >> xm.chuXe;
			cout << "Nhap nhan hieu: ";
			is >> xm.nhan;
			cout << "Nhap nha san xuat: ";
			is >> xm.nsx;
			return is;
		}
		friend ostream& operator << (ostream& os, const XeMay& xm){
			os << "BKS: " << xm.bien << ", chu: " << xm.chuXe 
			<< ", nhan hieu: " << xm.nhan << ", nsx: " << xm.nsx << endl;
			return os;
		}
		string getBKS(){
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
			int viTri = timKiem(bien);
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
				cout << bks_class << endl;
			}
		}
		int timKiem(string bien){
			int l = 0;
			int r = (int)ds.size()-1;
			while(l<=r){
				int mid = (l+r)/2;
				if(ds[mid].getBKS == bien){
					return mid;
				}
				if(ds[mid].getBKS < bien){
					l = mid + 1;
				}
				else{
					r = mid - 1;
				}
			}
			return -1;
		}
};

int main(){
	QLDS xm;	
}