import java.util.Scanner;

public class 00_lythuyet03 {

    // public static int getNumber(){
    //     return 1000;
    // }

    // public static void main(String[] args) {
    //     Scanner sc = new Scanner(System.in);
    //     System.out.println(getNumber());
    //     int m = getNumber();
    //     System.out.println(m);
    // }

    public static int getNumber(int n){
        return 1000 + n;
    }
    
    public static long giaiThua(int n){
        long res = 1;
        for(int i = 1; i <= n; i++){
            res *= i;
        }
        return res;
    }
    public static boolean check(int n){
        if(n % 2 == 0)
            return true;
        else
            return false;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println(getNumber(100));
        int m = getNumber(200);
        System.out.println(m);
        System.out.println(giaiThua(12));
        System.out.println(check(100));
        System.out.println(check(101));
    }
}