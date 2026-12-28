// 51:05

import java.util.Scanner;

public class bai_7_ham_tra_ve_true_false {
    
    public static boolean check(long n){
        int tong = 0;
        while(n != 0){
            tong += n % 10;
            n /= 10;
        }
        return tong % 10 == 8;
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        long x = sc.nextLong();
        if(check(x))
            System.out.println("28tech");
        else
            System.out.println("29tech");
    }
}
