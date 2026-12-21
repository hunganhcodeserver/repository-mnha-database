package hoclaptrinhjava;


import java.util.Scanner;

public class HocLapTrinh2{
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int k = sc.nextInt();
        if(k == 1){
            System.out.println("Java");
            System.out.println("Spring");
        }
        else if(k == 2){
            System.out.println("C#");
            System.out.println("ASP.Net");
        }
        else if(k == 3){
            System.out.println("Python");
            System.out.println("Flask");
        }
        else if(k == 4){
            System.out.println("HTML");
            System.out.println("CSS");
        }
        else{
            System.out.println("Golang");
        }
        System.out.println("End");
    }
}
