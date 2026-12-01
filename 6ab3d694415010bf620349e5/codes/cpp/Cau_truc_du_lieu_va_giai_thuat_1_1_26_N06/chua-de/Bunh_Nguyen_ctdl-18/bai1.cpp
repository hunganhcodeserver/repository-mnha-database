#include <iostream>
#include <vector>
#include <cstdlib>
#include <ctime>
using namespace std;

int main() {
    int n, chon;
    cout << "Nhap n: ";
    if (!(cin >> n) || n < 1 || n > 10000) {
        cout << "n phai tu 1 den 10000\n";
        return 1;
    }
    cout << "Chon mang: 1-Xau nhat  2-Ngau nhien  3-Tu nhap : ";
    if (!(cin >> chon) || chon < 1 || chon > 3) {
        cout << "Lua chon khong hop le\n";
        return 1;
    }

    vector<int> a(n + 1);               // dung chi so 1..n
    srand((unsigned)time(NULL));
    if (chon == 3) cout << "Nhap " << n << " phan tu: ";
    for (int i = 1; i <= n; i++) {
        if (chon == 1)      a[i] = 2 * (n - i + 1);  // toan so chan, giam dan
        else if (chon == 2) a[i] = rand() % 100;
        else if (!(cin >> a[i])) {
            cout << "Du lieu khong hop le\n";
            return 1;
        }
    }

    bool hien = (n <= 20);              // n lon thi khong in chi tiet
    if (n <= 50) {
        cout << "Mang a: ";
        for (int i = 1; i <= n; i++) cout << a[i] << ' ';
        cout << '\n';
    }

    int k = 0;
    long long cong = 0, chiaDu = 0, soSanhBang = 0, soSanhLon = 0, tangK = 0;

    for (int i = 1; i <= n; i++) {
        for (int j = i + 1; j <= n; j++) {
            cong++;
            chiaDu++;
            soSanhBang++;
            bool chan = ((a[i] + a[j]) % 2 == 0);
            bool lon = false;
            if (chan) {                 // && chi xet ve sau khi ve truoc dung
                soSanhLon++;
                lon = (a[i] > a[j]);
            }
            if (chan && lon) {
                k++;
                tangK++;
            }
            if (hien) {
                cout << "(i=" << i << ", j=" << j << ")  a[i]=" << a[i]
                     << ", a[j]=" << a[j]
                     << " | tong chan: " << (chan ? "Dung" : "Sai ")
                     << " | a[i]>a[j]: " << (!chan ? "bo qua" : (lon ? "Dung" : "Sai"))
                     << " | k=" << k << '\n';
            }
        }
    }

    long long soCap = (long long)n * (n - 1) / 2;
    long long tong = cong + chiaDu + soSanhBang + soSanhLon + tangK;

    cout << "\n===== KET QUA =====\n";
    cout << "k tra ve               : " << k << '\n';
    cout << "Phep cong a[i]+a[j]    : " << cong << '\n';
    cout << "Phep chia du %2        : " << chiaDu << '\n';
    cout << "Phep so sanh ==0       : " << soSanhBang << '\n';
    cout << "Phep so sanh a[i]>a[j] : " << soSanhLon << '\n';
    cout << "Phep tang k++          : " << tangK << '\n';
    cout << "Tong (khong tinh vong for): " << tong << '\n';
    cout << "\nCong thuc n(n-1)/2     : " << soCap << '\n';
    cout << "Xau nhat 5*n(n-1)/2    : " << 5 * soCap << '\n';
    cout << "Do phuc tap            : Theta(n^2)\n";
    return 0;
}