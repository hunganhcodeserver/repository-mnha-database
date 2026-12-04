#include <iostream>
using namespace std;

class Dathuc {
private:
    int bac;
    float* hs;

public:
    // 1. Hàm tạo không đối
    Dathuc() {
        bac = 0;
        hs = nullptr;
    }

    // 2. Hàm hủy
    ~Dathuc() {
        delete[] hs;
    }

    // 3. Toán tử nhập
    friend istream& operator>>(istream& is, Dathuc& dt) {
        cout << "Nhap bac: ";
        is >> dt.bac;
        dt.hs = new float[dt.bac + 1];
        for (int i = 0; i <= dt.bac; i++) {
            cout << "He so bac " << i << ": ";
            is >> dt.hs[i];
        }
        return is;
    }

    // 4. Toán tử xuất
    friend ostream& operator<<(ostream& os, const Dathuc& dt) {
        for (int i = dt.bac; i >= 0; i--) {
            os << dt.hs[i] << "x^" << i;
            if (i > 0) os << " + ";
        }
        return os << endl;
    }

    // 5. Hàm bạn trừ 2 đa thức cùng bậc (đúng theo đề bài)
    friend Dathuc operator-(const Dathuc& P, const Dathuc& Q) {
        Dathuc R;
        R.bac = P.bac;
        R.hs = new float[R.bac + 1];
        for (int i = 0; i <= R.bac; i++) {
            R.hs[i] = P.hs[i] - Q.hs[i];
        }
        return R;
    }
};

int main() {
    Dathuc P, Q;
    cout << "Nhap P:\n"; cin >> P;
    cout << "Nhap Q:\n"; cin >> Q;

    Dathuc R = P - Q;

    cout << "\nP = " << P;
    cout << "Q = " << Q;
    cout << "R = " << R;

    return 0; // Tự động chạy ~Dathuc() cho P, Q, R
}
