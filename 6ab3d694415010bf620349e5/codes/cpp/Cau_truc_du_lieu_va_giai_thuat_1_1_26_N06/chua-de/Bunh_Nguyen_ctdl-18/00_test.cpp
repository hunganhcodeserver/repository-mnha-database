#include <iostream>
#include <iomanip>
#include <vector>
#include <cmath>
using namespace std;

// Chay dung thuat toan cua de bai o truong hop xau nhat, tra ve so phep toan
long long demPhepToan(int n, bool hien) {
    vector<int> a(n + 1);
    for (int i = 1; i <= n; i++) a[i] = 2 * (n - i + 1);   // toan chan, giam dan

    long long dem = 0;
    int k = 0;
    for (int i = 1; i <= n; i++) {
        int soLan = 0;                     // so lan vong j chay voi i nay
        for (int j = i + 1; j <= n; j++) {
            soLan++;
            dem += 4;                      // +  %  ==  >   (xau nhat: luon xet ca 4)
            if ((a[i] + a[j]) % 2 == 0 && a[i] > a[j]) {
                k++;
                dem++;                     // k++
            }
        }
        if (hien)
            cout << "  i = " << i << " : vong j chay " << soLan << " lan\n";
    }
    return dem;
}

int main() {
    cout << "BUOC 1: Xem vong lap voi n = 6\n";
    long long t6 = demPhepToan(6, true);
    cout << "  Tong so cap = 5+4+3+2+1+0 = 15 = 6*5/2\n";
    cout << "  So phep toan = 5 * 15 = " << t6 << "\n\n";

    cout << "BUOC 2: Tang n gap doi va dem\n";
    cout << setw(6) << "n" << setw(14) << "T(n) dem" << setw(14) << "5n(n-1)/2"
         << setw(12) << "T(n)/n^2" << setw(14) << "T(2n)/T(n)" << setw(10) << "Bac" << '\n';

    cout << fixed << setprecision(4);
    long long truoc = 0;
    double bac = 0;
    for (int n = 10; n <= 5120; n *= 2) {
        long long t = demPhepToan(n, false);
        long long congThuc = 5LL * n * (n - 1) / 2;

        cout << setw(6) << n << setw(14) << t << setw(14) << congThuc
             << setw(12) << (double)t / ((double)n * n);
        if (truoc == 0) {
            cout << setw(14) << "-" << setw(10) << "-";
        } else {
            double tiSo = (double)t / truoc;
            bac = log(tiSo) / log(2.0);    // 2^bac = tiSo
            cout << setw(14) << tiSo << setw(10) << bac;
        }
        cout << '\n';
        truoc = t;
    }

    cout << "\nBUOC 3: Ket luan\n";
    cout << "  - T(n)/n^2 tien ve 2.5 (mot hang so khac 0)\n";
    cout << "  - n gap doi thi T(n) gap khoang 4 = 2^2 lan\n";
    cout << "  - Bac do duoc = " << setprecision(2) << bac << '\n';
    cout << "  => T(n) = 5n(n-1)/2, do phuc tap Theta(n^2)\n";

    cout << "\nNhan Enter de thoat...";
    cin.get();
    return 0;
}