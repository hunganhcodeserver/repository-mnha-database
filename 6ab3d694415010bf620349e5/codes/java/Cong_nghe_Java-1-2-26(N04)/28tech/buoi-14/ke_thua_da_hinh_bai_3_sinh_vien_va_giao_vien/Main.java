package ke_thua_da_hinh_bai_3_sinh_vien_va_giao_vien;

import java.util.*;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = Integer.parseInt(sc.nextLine());
        ArrayList<SinhVien> list1 = new ArrayList<>();
        ArrayList<GiaoVien> list2 = new ArrayList<>();
        for(int i = 0; i < n; i++){
            String ma = sc.nextLine();
            if(ma.charAt(0) == 'G'){
                GiaoVien x = new GiaoVien(ma, sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(),
                Integer.parseInt(sc.nextLine()));
                x.chuanHoaNgaySinh();
                x.chuanHoaTen();
                list2.add(x);
            }
            else {
                SinhVien x = new SinhVien(ma, sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(),
                Double.parseDouble(sc.nextLine()));
                x.chuanHoaNgaySinh();
                x.chuanHoaTen();
                list1.add(x);
            }
        }
        
        System.out.println("DANH SACH GIAO VIEN: ");
        for(GiaoVien x : list2){
            System.out.println(x);
        }
        
        System.out.println("DANH SACH SINH VIEN: ");
        for(SinhVien x : list1){
            System.out.println(x);
        }
    }
}
