package hoclaptrinhjava;

import java.util.Scanner;

//n++ vs ++n
//n-- vs --n
public class HocLapTrinh4 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        char c = 'A';
        System.out.println(c);
        System.out.println((int)c);
        int d = c;
        System.out.println(d);
        int e = c + 10;
        System.out.println(e);
        ++c;
        System.out.println(c);
        System.out.println("");
        System.out.println((char)(c + 32));
    }
}
