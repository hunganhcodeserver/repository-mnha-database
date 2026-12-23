import java.util.Scanner;

public class bai_2_tham_so {

    public static void display(long x, long y, long z) {
        //code here
        System.out.println(y + " " + x + " " + z);
        System.out.println(x + y + z);
        System.out.println("KET THUC!");
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        long a = sc.nextLong(), b = sc.nextLong(), c = sc.nextLong();
        display(a, b, c);
    }
}