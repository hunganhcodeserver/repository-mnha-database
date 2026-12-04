#include <bits/stdc++.h>
using namespace std;

class Dathuc{
  private:
      int bac;
      double* hs;
  public:  
      Dathuc(){
          bac = 0;
          hs = nullptr;
      }
      
      ~DaThuc(){
          delete hs[];
      }
      
      friend istream& operator >> (istream& is, Dathuc dt){
          cout << "Nhap bac: ";
          is >> dt.bac;
          dt.hs = new double[dt.bac + 1];
          for(int i = 0; i <= dt.bac; i++){
              cout << "He so bac " << i << ": ";
              is >> dt.hs[i];
          }
          return is;
      }
      
      friend ostream& operator << (ostream& os, const Dathuc& dt){
          os << "Ham = ";
          for(int i = 0; i <= dt.bac; i++){
              os << dt.hs[i] << "x^" << i;
              if(i > 0 && i < dt.bac) os << " + ";
          }
          return os;
      }
};

int main() {
    // freopen("input.txt", "r", stdin);
    // freopen("output.txt", "w", stdout);
    int a, b;
    cout << "Nhap a, b: ";
    cin >> a >> b;
    cout << "Tong = " << a + b << endl;
    return 0;
}
