package ke_thua_da_hinh_bai_3_sinh_vien_va_giao_vien;

import java.util.*;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = Integer.parseInt(sc.nextLine());
        ArrayList<SinhVien> list = new ArrayList<>();
        for(int i = 0; i < n; i++){
            SinhVien s = new SinhVien(String.format("%04d", i + 1), sc.nextLine(), sc.nextLine(),
            sc.nextLine(), sc.nextLine(), Double.parseDouble(sc.nextLine()));
            s.chuanHoaTen();
            s.chuanHoaNgaySinh();
            list.add(s);
        }
        for(SinhVien x : list){
            System.out.println(x);
        }
    }
}
