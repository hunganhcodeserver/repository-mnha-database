import java.util.Scanner;

public class Main {
    public static boolean check(long n){
        if(n == 0) return false;
        int c = 0, l = 0;
        while(n != 0){
            if(n % 2 == 0)
                ++c;
            else
                ++l;
        }
        return c == l;
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        long n = nextLong();
        
    }
}
