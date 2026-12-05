#include <bits/stdc++.h>
using namespace std;

void lap1(int n) {
    int dem = 0;

    for (int i = 0; i < n; i++) {
        cout << "\nLan i = " << i + 1 << ": i = " << i << endl;

        for (int j = 1; j < n; j += 2) {
            cout << "i = " << i << ", j = " << j << endl;
            dem++;
        }
    }

    cout << "\nTong so lan lap: " << dem << endl;
}

int main() {
    int n;
    cout << "Nhap n: ";
    cin >> n;
    lap1(n);
    return 0;
}