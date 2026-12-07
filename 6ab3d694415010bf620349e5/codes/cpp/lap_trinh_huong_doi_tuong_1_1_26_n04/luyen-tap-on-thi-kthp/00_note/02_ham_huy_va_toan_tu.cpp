#include <bits/stdc++.h>
using namespace std;

class Dathuc {
    private:
        int bac;
        float* hs;
    public:
        // ham tao khong doi
        Dathuc() {
            bac = 0;
            hs = nullptr;
        }

        // ham huy
        ~Dathuc() {
            delete[] hs;
        }

        // toan tu nhap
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

        // toan tu xuat
        friend ostream& operator<<(ostream& os, Dathuc dt) {
            for (int i = dt.bac; i >= 0; i--) {
                os << dt.hs[i] << "x^" << i;
                if (i > 0) os << " + ";
            }
            return os << endl;
        }

        // toan tu tru (-)
        friend Dathuc operator-(Dathuc P, Dathuc Q) {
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
    cin >> P >> Q;
    cout << P - Q;
    return 0;
}
