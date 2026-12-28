import java.util.Scanner;

public class bai_10_ham_goi_ham {
    public static boolean chanLe(int n){
        if(n == 0) return true;
        int c = 0, l = 0;
        while(n != 0){
            if(n % 2 == 0)
                ++c;
            else
                ++l;
            n /= 10;
        }
        return c > l;
    }
    
    public static boolean check(int n){
        int tong = 0;
        while(n != 0){
            tong += n % 10;
            n /= 10;
        }
        return chanLe(tong);
    }
    
    //thay doi de k = n = 20
    public static int change(int n){
        n = 20;
        return n;
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int k = 10;
        k = change(k);
        System.out.println(k);
    }
}
