package ke_thua_da_hinh_bai_3_sinh_vien_va_giao_vien;

import java.util.*;

public class Main_1 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = Integer.parseInt(sc.nextLine());
        ArrayList<Nguoi> list = new ArrayList<>();
        for(int i = 0; i < n; i++){
            String ma = sc.nextLine();
            if(ma.charAt(0) == 'G'){
                Nguoi x = new GiaoVien(ma, sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(),
                Integer.parseInt(sc.nextLine()));
                x.chuanHoaNgaySinh();
                x.chuanHoaTen();
                list.add(x);
            }
            else {
                Nguoi x = new SinhVien(ma, sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(),
                Double.parseDouble(sc.nextLine()));
                x.chuanHoaNgaySinh();
                x.chuanHoaTen();
                list.add(x);
            }
        }
        
        System.out.println("DANH SACH GIAO VIEN: ");
        for(Nguoi x : list){
            if(x instanceof GiaoVien)
                System.out.println(x);
        }
        
        System.out.println("DANH SACH SINH VIEN: ");
        for(Nguoi x : list){
            if(x instanceof SinhVien)
                System.out.println(x);
        }
    }
}
