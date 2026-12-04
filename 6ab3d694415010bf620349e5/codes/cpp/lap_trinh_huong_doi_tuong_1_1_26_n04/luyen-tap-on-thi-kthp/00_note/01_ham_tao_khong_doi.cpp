#include <iostream>
using namespace std;

class SinhVien {
private:
    string ten;
    int tuoi;

public:
    // Hàm tạo không đối số
    SinhVien() {
        ten = "Chua co ten";
        tuoi = 18;
        cout << "Da goi ham tao khong doi so!\n";
    }

    void hienThi() {
        cout << "Ten: " << ten << ", Tuoi: " << tuoi << endl;
    }
};

int main() {
    SinhVien sv1; // Tự động gọi hàm tạo không đối số
    sv1.hienThi();
    return 0;
}
