package hoclaptrinhjava;


import java.util.Scanner;


public class HocLapTrinh3 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        switch(n){
            case 1: {
                System.out.println("HTML");
                break;
            }
            case 2: {
                System.out.println("CSS");
                break;
            }
            case 3: {
                System.out.println("Python");
                break;
            }
            default: {
                System.out.println("C#");
            }
        }
    }
}
