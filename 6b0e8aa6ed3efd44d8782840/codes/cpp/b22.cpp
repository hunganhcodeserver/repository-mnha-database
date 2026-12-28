#include <iostream>
#include <string>
#include <vector>
using namespace std;

struct Node {
    int next[26];
    int prefixCount;

    Node() {
        for (int i = 0; i < 26; ++i)
            next[i] = -1;
        prefixCount = 0;
    }
};

class Trie {
private:
    vector<Node> nodes;

public:
    Trie() {
        nodes.push_back(Node()); // Nut goc
    }

    void add(const string& word) {
        int current = 0;

        for (char c : word) {
            int index = c - 'a';

            if (nodes[current].next[index] == -1) {
                nodes[current].next[index] = nodes.size();
                nodes.push_back(Node());
            }

            current = nodes[current].next[index];
            nodes[current].prefixCount++;
        }
    }

    int find(const string& prefix) {
        int current = 0;

        for (char c : prefix) {
            int index = c - 'a';

            if (nodes[current].next[index] == -1)
                return 0;

            current = nodes[current].next[index];
        }

        return nodes[current].prefixCount;
    }
};

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int n;
    cin >> n;

    Trie dictionary;

    for (int i = 0; i < n; ++i) {
        string operation, word;
        cin >> operation >> word;

        if (operation == "add")
            dictionary.add(word);
        else if (operation == "find")
            cout << dictionary.find(word) << '\n';
    }

    return 0;
}
