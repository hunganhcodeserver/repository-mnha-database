#include <bits/stdc++.h>
using namespace std;



/*Câu 3. (3.0 điểm) Thực hiện các yêu cầu sau đây:

Xây dựng lớp biểu diễn các đối tượng thí sinh gồm các thuộc tính: 
số báo danh (SBD), họ tên, năm sinh, giới tính, điểm thi toán, lý, hóa; 
các toán tử nhập >>, xuất <<, phương thức lấy SBD.
Xây dựng lớp Quản lý một danh sách thí sinh của một cuộc thi bằng danh sách liên kết 
(sử dụng lớp list của C++), có các phương thức sau: 
Thêm một thí sinh, Xóa một thí sinh theo mã, 
In danh sách thí sinh lên màn hình, 
Tìm kiếm thí sinh theo SBD bằng thuật toán tìm kiếm tuần tự.

*/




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
                if(it->getSBD() == ts.getSBD()){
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
        cout << "Tim thay sinh vien tai ket qua " << i+1 << "!\n";
    }
    else{
        cout << "Khong tim thay thi sinh!\n";
    }
    cout << endl;
    
    //xoa bang sbd
    ThiSinh x;
    ds.xoa(x);
    cout << "\n=====DANH SACH SAU KHI XOA=====\n";
    ds.in();
    
    return 0;
}
