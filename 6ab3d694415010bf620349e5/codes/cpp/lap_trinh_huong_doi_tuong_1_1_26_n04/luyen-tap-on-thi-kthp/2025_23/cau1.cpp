#include <bits/stdc++.h>
using namespace std;

class Dathuc {
private:
    int bac;
    double hs[100];

public:
    Dathuc() {
        bac = 0;
        hs[0] = 0;
    }

    ~Dathuc() {}

    friend istream& operator>>(istream& is, Dathuc& dt) {
        cout << "Nhap bac (0-99): ";
        is >> dt.bac;

        if (dt.bac < 0 || dt.bac > 99) {
            cout << "Loi: Bac da thuc phai tu 0 den 99!\n";
            exit(1); //return 1
        }

        for (int i = 0; i <= dt.bac; i++) {
            cout << "He so bac " << i << ": ";
            is >> dt.hs[i];
        }

        return is;
    }

    friend ostream& operator<<(ostream& os, const Dathuc& dt) {
        for (int i = 0; i <= dt.bac; i++) {
            os << dt.hs[i] << "x^" << i;
            if (i < dt.bac) os << " + ";
        }
        return os;
    }

    friend Dathuc operator-(const Dathuc& P, const Dathuc& Q) {
        Dathuc R;
        if (P.bac != Q.bac) {
            R.bac = -1;
            return R;
        }
        R.bac = P.bac;
        for (int i = 0; i <= R.bac; i++) {
            R.hs[i] = P.hs[i] - Q.hs[i];
        }
        return R;
    }

    bool loi() const {
        return bac == -1;
    }
};

int main() {
    Dathuc P, Q;

    cout << "=========NHAP=========\n";

    cout << "Nhap da thuc P:\n";
    cin >> P;
    cout << "Nhap da thuc Q:\n";
    cin >> Q;

    Dathuc R = P - Q;

    cout << "\n=========XUAT=========\n";
    cout << "P = " << P << endl;
    cout << "Q = " << Q << endl;
    if (R.loi()) {
        cout << "Loi: khong tinh R do P va Q khac bac.\n";
    } else {
        cout << "R = " << R << endl;
    }

    return 0;
}