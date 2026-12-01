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
      
      void count(Node<T>*H, T x){
          if(H == nullptr){
              return;
          }
          if(H->elem == x){
              dem++;
          }
          for(Node<T>*p : H->child){
              count(p, x);
          }
      }
      
      void high(Node<T>* H){
          if(H == nullptr){
              return ;
          }
          if(k > h){
              h = k;
          }
          for(Node<T>*p : H->child){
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
        
        Node(T x){
            elem = x;
        }
        
        int count(Node<T>* H, T x){
            if(H == nullptr){
                return 0;
            }
            int dem = 0;
            if(H->elem == x){
                dem++;
            }
            for(Node<T> *p : H->child){
                dem += count(p, x);
            }
            return dem;
        }
        
        int high(Node2<T>*p : H->child){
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
}