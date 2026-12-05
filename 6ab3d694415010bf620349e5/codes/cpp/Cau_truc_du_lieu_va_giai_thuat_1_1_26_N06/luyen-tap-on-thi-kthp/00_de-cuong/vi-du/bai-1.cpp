#include <bits/stdc++.h>
using namespace std;

void lap1(int n) {
    int dem = 0;

    for (int i = 0; i < n; i++) {
        for (int j = 1; j < n; j += 2) {
            dem++;
        }
    }

    cout << "Tong so lan lap: " << dem << endl;
}

int main() {
    int n;
    cout << "Nhap n: ";
    cin >> n;

    lap1(n);

    return 0;
}