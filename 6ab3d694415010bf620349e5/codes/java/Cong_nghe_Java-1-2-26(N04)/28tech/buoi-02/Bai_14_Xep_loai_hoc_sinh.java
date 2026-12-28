import java.util.Scanner;


public class Bai_14_Xep_loai_hoc_sinh {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        double a = sc.nextDouble(), b = sc.nextDouble(), c = sc.nextDouble(), d = sc.nextDouble();
        double trungBinh = (a + b + 2 * c + 3 * d) / 7;
        if(trungBinh >= 8){
            System.out.println("GIOI");
        }
        else if(trungBinh >= 6.5){
            System.out.println("KHA");
        }
        else if(trungBinh >= 5){
            System.out.println("TRUNG BINH");
        }
        else if(trungBinh < 5){
            System.out.println("YEU");
        }
    }
}
