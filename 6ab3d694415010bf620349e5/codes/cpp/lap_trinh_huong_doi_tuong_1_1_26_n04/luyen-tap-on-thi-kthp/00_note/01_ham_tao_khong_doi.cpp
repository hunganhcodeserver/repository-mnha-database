
#include <iostream>
using namespace std;

class SinhVien {
private:
    string ten;
    int tuoi;

public:
    // Ham tao khong doi so
    SinhVien() {
        ten = "Chua co ten";
        tuoi = 0;
        cout << "Goi ham tao khong doi so!\n";
    }

    // Ham tao co doi so
    SinhVien(string t, int tuoi) {
        ten = t;
        this->tuoi = tuoi;
        cout << "Goi ham tao co doi so!\n";
    }

    void hienThi() {
        cout << "Ten: " << ten << ", Tuoi: " << tuoi << endl;
    }
};

int main() {
    // Sinh vien co thong tin
    SinhVien sv1("Nguyen Van An", 20);

    // Sinh vien khong co thong tin
    SinhVien sv2;

    cout << "\nThong tin sinh vien 1:\n";
    sv1.hienThi();

    cout << "\nThong tin sinh vien 2:\n";
    sv2.hienThi();

    return 0;
}
