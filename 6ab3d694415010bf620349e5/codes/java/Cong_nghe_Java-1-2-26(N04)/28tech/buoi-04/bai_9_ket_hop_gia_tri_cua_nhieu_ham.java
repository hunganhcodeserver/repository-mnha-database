import java.util.Scanner;

public class bai_9_ket_hop_gia_tri_cua_nhieu_ham {
    public static boolean chua6(int n){
        while(n != 0){
            if(n % 10 == 6)
                return true;
            n /= 10;
        }
        return false;
    }
    
    public static boolean tongChan(int n){
        int tong = 0;
        while (n != 0){
            tong += n % 10;
            n /= 10;
        }
        return tong % 2 == 0;
    }
    
    public static boolean chanLe(int n){
        int c = 0, l = 0;
        while(n != 0){
            if((n % 10) % 2 == 0) ++c;
            else ++l;
            n /= 10;
        }
        return l > c; 
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int a = sc.nextInt(), b = sc.nextInt();
        for(int i = a; i <= b; i++){
            if(chua6(i) && tongChan(i) && chanLe(i)){
                System.out.print(i + " ");
            }
        }
    }
}
