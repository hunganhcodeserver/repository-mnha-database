// Khái niệm: Cây (Tree) là một cấu trúc dữ liệu phi tuyến tính dùng để 
// mô phỏng mối quan hệ phân cấp (cha - con) giữa các phần tử.

#include<bits/stdc++.h>

using namespace std;

template <class T>

class Node1{
  public:
      T elem;
      vector<Node1<T>*> child;
      int dem = 0;
      int k = 0;
      int h = 0;
      
      Node1(T x){
          elem = x;
      }
      
      void count(Node1<T>* H, T x){
          if(H == nullptr){
              return;
          }
          if(H->elem == x){
              dem++;
          }
          for(Node1<T>*p : H->child){
              count(p, x);
          }
      }
      
      void high(Node1<T>* H){
          if(H == nullptr){
              return ;
          }
          if(k > h){
              h = k;
          }
          for(Node1<T>*p : H->child){
              k++;
              high(p);
              k--;
          }
      }
};

template <class T>

class Node2{
    public:
        T elem;
        vector<Node2<T>*> child;
        
        Node2(T x){
            elem = x;
        }
        
        int count(Node2<T>* H, T x){
            if(H == nullptr){
                return 0;
            }
            int dem = 0;
            if(H->elem == x){
                dem++;
            }
            for(Node2<T> *p : H->child){
                dem += count(p, x);
            }
            return dem;
        }
        
        int high(Node2<T>* H){
            if(H == nullptr){
                return -1;
            }
            int h = -1;
            for(Node2<T>*p : H->child){
                int k = high(p);
                if(k > h){
                    h = k;
                }
            }
            return h+1;
        }
};



int main(){
    /*        1
            / | \
           2  5  3
          / \     \
         5   4     6
                    \
                     5       */

    // Cách 1: Node1
    Node1<int>* a = new Node1<int>(1);
    Node1<int>* b = new Node1<int>(2);
    Node1<int>* c = new Node1<int>(5);
    Node1<int>* d = new Node1<int>(3);
    Node1<int>* e = new Node1<int>(5);
    Node1<int>* f = new Node1<int>(4);
    Node1<int>* g = new Node1<int>(6);
    Node1<int>* i = new Node1<int>(5);

    a->child = {b, c, d};
    b->child = {e, f};
    d->child = {g};
    g->child = {i};

    a->count(a, 5);
    a->high(a);
    cout << "Node1:" << endl;
    cout << "So nut co gia tri 5: " << a->dem << endl;
    cout << "Do cao cua cay: " << a->h << endl;

    // Cách 2: Node2
    Node2<int>* A = new Node2<int>(1);
    Node2<int>* B = new Node2<int>(2);
    Node2<int>* C = new Node2<int>(5);
    Node2<int>* D = new Node2<int>(3);
    Node2<int>* E = new Node2<int>(5);
    Node2<int>* F = new Node2<int>(4);
    Node2<int>* G = new Node2<int>(6);
    Node2<int>* I = new Node2<int>(5);

    A->child = {B, C, D};
    B->child = {E, F};
    D->child = {G};
    G->child = {I};

    cout << "Node2:" << endl;
    cout << "So nut co gia tri 5: " << A->count(A, 5) << endl;
    cout << "Do cao cua cay: " << A->high(A) << endl;

    return 0;
}