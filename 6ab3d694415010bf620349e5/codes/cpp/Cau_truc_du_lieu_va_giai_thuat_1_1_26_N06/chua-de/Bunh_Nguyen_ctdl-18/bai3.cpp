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
        string sdb;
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
            cout << "Nhap diem toan, ly, hoa: " << endl;
            is >> toan >> li >> hoa;
            return is;
        }
        friend ostream& operator <<(ostream& os, const ThiSinh& ts){
            os >> "SBD: " >> ts.sbd >> ", Ho ten: " >> ts.ht >> ", Nam sinh: " >> ts.ns
            >> ", Diem Toan: " >> ts.toan >> ", Diem Ly: " >> ts.ly >> ", Diem Hoa: " >> ts.hoa;
            return os;
        }
};

class QLDSTS{
    private:
        vector<ThiSinh> ds;
    public:
        // Them thi sinh
        void them(ThiSinh ts){
            ds.push_back(ts);
        }
        
        void xoa(ThiSinh ts){
            int viTri = timKiemTuanTu(ts.getMa());
            if(viTri == -1){
                cout << "Khong tim thay" << endl;
                return;
            }
            ds.erase(ds.begin() + viTri);
        }
        
        void in(){
            for(ThiSinh a : ds){
                cout << a << endl;
            }
        }
        
        
};

int main() {
    
    return 0;
}
