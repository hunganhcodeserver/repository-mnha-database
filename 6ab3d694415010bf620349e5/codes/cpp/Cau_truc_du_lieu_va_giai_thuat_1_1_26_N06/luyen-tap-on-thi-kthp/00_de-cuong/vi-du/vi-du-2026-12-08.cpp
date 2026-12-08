
#include <bits/stdc++.h>
using namespace std;

int main()
{
    int n = 5;

    int ganMe = 0, ssMe = 0, lapMe = 0;
    int ganCon = 0, ssCon = 0, lapCon = 0;

    for(int i=2, ganMe = ganMe + 1; i<=n; i++, lapMe++)
    {
        ssMe++;

        cout << "\ni = " << i << endl;

        for(int j=1, ganCon = ganCon + 1; j<=n; j++, lapCon++)
        {
            ssCon++;

            cout << "    j = " << j << endl;
        }

        ssCon++; // lần so sánh cuối cùng để thoát vòng con
    }

    ssMe++; // lần so sánh cuối cùng để thoát vòng mẹ

    cout << "\n===== KET QUA =====" << endl;

    cout << "\nVONG FOR ME:" << endl;
    cout << "So phep gan: " << ganMe << endl;
    cout << "So phep so sanh: " << ssMe << endl;
    cout << "So phep lap (i++): " << lapMe << endl;

    cout << "\nVONG FOR CON:" << endl;
    cout << "So phep gan: " << ganCon << endl;
    cout << "So phep so sanh: " << ssCon << endl;
    cout << "So phep lap (j++): " << lapCon << endl;

    return 0;
}
