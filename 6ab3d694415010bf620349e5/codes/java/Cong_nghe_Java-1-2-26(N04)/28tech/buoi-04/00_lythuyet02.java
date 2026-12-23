import java.util.Scanner;

public class 00_lythuyet02{
    public static void xinChao(int n, float m, char c){
        System.out.println(n + " " + m + " " + c);
    }
    public static void main(String[] args){
        Scanner sc = new Scanner(System.in);
        xinChao(100, 3.5F, '@');
    }
}