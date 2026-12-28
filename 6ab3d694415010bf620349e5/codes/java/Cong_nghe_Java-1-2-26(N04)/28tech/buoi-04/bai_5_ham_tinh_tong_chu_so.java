import java.util.Scanner;


public class bai_5_ham_tinh_tong_chu_so {
    public static int sum_digit(long n){
        int tong = 0;
        while(n != 0){
            tong += n % 10;
            n /= 10;
        }
        return tong;
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        long a = sc.nextLong();
        System.out.println(sum_digit(a));
    }
}
