
#include <bits/stdc++.h>
using namespace std;

int main()
{
    int n = 5;
    int a[100] = {0, 1, 2, 3, 4, 5};

    int ganMe = 0, ssMe = 0, tangMe = 0, lapMe = 0;
    int ganCon = 0, ssCon = 0, tangCon = 0, lapCon = 0;

    int ganKhac = 0, ssKhac = 0, tangKhac = 0;

    int k = 0;
    ganKhac++; // k = 0

    for(int i=2; i<=n; i++)
    {
        ssMe++; // i <= n
        lapMe++; // thân vòng mẹ

        int ok = 1;
        ganKhac++; // ok = 1

        for(int j=1; j<=k; j++)
        {
            ssCon++; // j <= k
            lapCon++; // thân vòng con

            ssKhac++; // a[i] == a[j]

            if(a[i] == a[j])
            {
                ok = 0;
                ganKhac++;
                break;
            }

            tangCon++; // j++
        }

        ssCon++; // lần kiểm tra cuối j <= k

        ssKhac++; // if(ok)

        if(ok)
        {
            k++;
            tangKhac++; // ++k

            a[k] = a[i];
            ganKhac++; // phép gán
        }

        tangMe++; // i++
    }

    ssMe++; // lần kiểm tra cuối i <= n

    n = k;
    ganKhac++; // n = k

    cout << "\n===== FOR ME =====\n";
    cout << "So phep gan i: " << 1 << endl;
    cout << "So phep so sanh: " << ssMe << endl;
    cout << "So phep tang: " << tangMe << endl;
    cout << "So lan lap: " << lapMe << endl;

    cout << "\n===== FOR CON =====\n";
    cout << "So phep gan j: " << ganCon + lapMe << endl;
    cout << "So phep so sanh: " << ssCon << endl;
    cout << "So phep tang: " << tangCon << endl;
    cout << "So lan lap: " << lapCon << endl;

    cout << "\n===== CAC CAU LENH KHAC =====\n";
    cout << "So phep gan: " << ganKhac << endl;
    cout << "So phep so sanh: " << ssKhac << endl;
    cout << "So phep tang: " << tangKhac << endl;

    cout << "\n===== TONG KET =====\n";
    cout << "k = " << k << endl;
    cout << "n = " << n << endl;

    return 0;
}
