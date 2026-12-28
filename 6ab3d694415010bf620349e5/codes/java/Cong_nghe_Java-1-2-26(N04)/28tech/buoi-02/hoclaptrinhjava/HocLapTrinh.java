package hoclaptrinhjava;

import java.util.Scanner;

public class HocLapTrinh{
    public static void main(String[] args){
        Scanner sc = new Scanner(System.in);
        int n = 10;
        n++;
        System.out.println(n++);
        System.out.println(n);
        System.out.println(++n);
        System.out.println(n);
        //điều kiện
        System.out.println("");
        if((n % 2) == 0){
            System.out.println("a");
            if(n / 2 == 5){
                System.out.println("b");
                if(n % 3 == 0){
                    System.out.println("c");
                }
                System.out.println("d");
            }
            System.out.println("e");
            if(!(n != 10)){
                System.out.println("f");
            }
            System.out.println("g");
        }
        System.out.println("h");
        // toán tử
        System.out.println("");
        int n1 = true ? 100 : 200;
        System.out.println(n1);
        int n2 = false ? 100 : 200;
        System.out.println(n2);
        // rẽ nhánh
        System.out.println("");
        int n3 = 10;
        if(n3 > 0){
            System.out.println("28tech");
            System.out.println("Spring");
        }
        System.out.println("end");
    }
}