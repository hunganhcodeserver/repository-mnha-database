import java.util.Scanner;

public class bai_4_gia_tri_tra_ve_cua_ham {
    public static int solve(int a, int b, int c){
        //code here
        System.out.println("28tech.com.vn");
        System.out.println(2 * a + " " + 3 * b + " " + 4 * c);
        return a * b * c;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int a = sc.nextInt(), b = sc.nextInt(), c = sc.nextInt();
        System.out.println(solve(a, b, c));
    }
}
