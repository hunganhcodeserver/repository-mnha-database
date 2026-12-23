import java.util.Scanner;

public class bai_9_ket_hop_gia_tri_cua_nhieu_ham {
    public static boolean chua6(int n){
        while(n != 0){
            if(n % 10 == 6)
                return true;
            n /= 10;
        }
        return false;
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Hello " + s.getName());
    }
}
