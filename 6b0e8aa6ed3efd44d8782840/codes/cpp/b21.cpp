#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;

class MaxHeap {
private:
    vector<long long> heap;

    void siftUp(size_t i) {
        while (i > 0) {
            size_t parent = (i - 1) / 2;
            if (heap[parent] >= heap[i]) break;
            swap(heap[parent], heap[i]);
            i = parent;
        }
    }

    void siftDown(size_t i) {
        while (true) {
            size_t largest = i;
            size_t left = 2 * i + 1;
            size_t right = 2 * i + 2;

            if (left < heap.size() && heap[left] > heap[largest])
                largest = left;
            if (right < heap.size() && heap[right] > heap[largest])
                largest = right;

            if (largest == i) break;
            swap(heap[i], heap[largest]);
            i = largest;
        }
    }

public:
    bool empty() const {
        return heap.empty();
    }

    void push(long long value) {
        heap.push_back(value);
        siftUp(heap.size() - 1);
    }

    long long pop() {
        if (empty()) throw out_of_range("Heap rong");

        long long result = heap[0];
        heap[0] = heap.back();
        heap.pop_back();

        if (!empty()) siftDown(0);
        return result;
    }
};

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int n;
    if (!(cin >> n) || n < 0) return 0;

    MaxHeap heap;

    for (int i = 0; i < n; ++i) {
        long long x;
        cin >> x;
        heap.push(x);
    }

    bool first = true;
    while (!heap.empty()) {
        if (!first) cout << ' ';
        cout << heap.pop();
        first = false;
    }

    cout << '\n';
    return 0;
}
