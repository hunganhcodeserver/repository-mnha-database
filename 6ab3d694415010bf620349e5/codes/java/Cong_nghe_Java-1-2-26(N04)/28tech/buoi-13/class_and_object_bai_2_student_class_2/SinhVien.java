package class_and_object_bai_2_student_class_2;

import java.util.Scanner;

public class SinhVien{
    private String ma, ten, ngaySinh, lop;
    private double gpa;
    
    public SinhVien(String ma, String ten, String ngaySinh, String lop, double gpa){
        this.ma = ma;
        this.ten = ten;
        this.ngaySinh = ngaySinh;
        this.lop = lop;
        this.gpa = gpa;
    }
    
    public void chuanHoaTen(){
        
    }
    
    public void chuanHoaNgaySinh(){
        
    }
    
    public void printInformation(){
        System.out.println(ma + " " + ten + " " + ngaySinh + " " + lop + " " + String.format("%.2f", gpa));
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        SinhVien s = new SinhVien(sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextDouble());
        s.chuanHoaNgaySinh();
        s.chuanHoaTen();
        s.printInformation();
    }
}