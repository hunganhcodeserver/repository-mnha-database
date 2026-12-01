// Khái niệm: Cây (Tree) là một cấu trúc dữ liệu phi tuyến tính dùng để 
// mô phỏng mối quan hệ phân cấp (cha - con) giữa các phần tử.

#include<bits/sdtc++.h>

using namespace std;

template <class T>;

class Node{
  public:
      T elem;
      vector<Node<T>*> child;
      Node(T x){
          elem = x;
      }
      void count1 (Node<T>*H, T x){
          if(H == nullptr){
              return 0;
          }
      }
};

