#include <bits/stdc++.h>
using namespace std;

int main() {
    // Tối ưu tốc độ nhập xuất
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    queue<int> q;
    int n;
    
    // Nhập số lượng phần tử
    if (!(cin >> n)) return 0;

    // Đẩy n phần tử vào queue
    for (int i = 0; i < n; i++) {
        int x;
        cin >> x;
        q.push(x);
    }

    // Kiểm tra thông tin cơ bản
    cout << "Kich thuoc ban dau: " << q.size() << "\n";
    if (!q.empty()) {
        cout << "Phan tu dau (front): " << q.front() << "\n";
        cout << "Phan tu cuoi (back): " << q.back() << "\n";
    }

    // Xóa 1 phần tử ở đầu hàng đợi (nếu có)
    if (!q.empty()) {
        cout << "Lay ra (pop): " << q.front() << "\n";
        q.pop();
    }

    // In ra các phần tử còn lại theo thứ tự FIFO (vào trước ra trước)
    cout << "Cac phan tu con lai: ";
    while (!q.empty()) {
        cout << q.front() << " ";
        q.pop();
    }
    cout << "\n";

    return 0;
}