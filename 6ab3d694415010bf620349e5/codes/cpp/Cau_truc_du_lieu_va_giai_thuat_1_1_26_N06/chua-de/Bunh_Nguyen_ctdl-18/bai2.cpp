// Khái niệm: Cây (Tree) là một cấu trúc dữ liệu phi tuyến tính dùng để 
// mô phỏng mối quan hệ phân cấp (cha - con) giữa các phần tử.

#include<bits/stdc++.h>

using namespace std;

template <class T>

class Node{
  public:
      T elem;
      vector<Node<T>*> child;
      int dem = 0;
      int k = 0;
      int h = 0;
      
      Node(T x){
          elem = x;
      }
      
      void count1 (Node<T>*H, T x){
          if(H == nullptr){
              return;
          }
          if(H->elem == x){
              dem++;
          }
          for(Node<T>*p : H->child){
              count1(p, x);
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