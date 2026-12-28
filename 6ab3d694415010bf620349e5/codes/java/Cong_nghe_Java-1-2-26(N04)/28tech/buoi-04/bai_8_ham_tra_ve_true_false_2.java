import java.util.Scanner;

public class bai_8_ham_tra_ve_true_false_2 {
    public static boolean check(long n){
        if(n == 0) return false;
        int c = 0, l = 0;
        while(n != 0){
            if(n % 2 == 0)
                ++c;
            else
                ++l;
            n /= 10;
        }
        return c == l;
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