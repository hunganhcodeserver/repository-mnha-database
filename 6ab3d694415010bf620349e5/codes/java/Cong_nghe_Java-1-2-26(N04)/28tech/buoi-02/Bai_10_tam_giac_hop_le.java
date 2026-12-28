import java.util.Scanner;


public class Bai_10_tam_giac_hop_le {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int a = sc.nextInt(), b = sc.nextInt(), c = sc.nextInt();
        if((a > 0) && (b > 0) && (c > 0) && (a + b > c) && (a + c > b) && (b + c > a)){
            System.out.println("YES");
        }
        else{
            System.out.println("NO");
        }
    }
}
