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
        String[] a = ten.toLowerCase().trim().split("\\s+");
        String res = "";
        for(String x : a){
            res += Character.toUpperCase(x.charAt(0));
            for(int i = 1; i < x.length(); i++){
                res += x.charAt(i);
            }
            res += " ";
        }
        ten = res.trim();
    }
    
    public void chuanHoaNgaySinh(){
        String[] a = ngaySinh.split("/");
        ngaySinh = String.format("%02d/%02d/%04d", Integer.parseInt(a[0]), Integer.parseInt(a[1]), Integer.parseInt(a[2]));
    }
    
    public void printInformation(){
        System.out.println(ma + " " + ten + " " + ngaySinh + " " + lop + " " + String.format("%.2f", gpa));
    }
    
    @Override
    public String toString(){
        return ma + " " + ten + " " + ngaySinh + " " + lop + " " + String.format("%.2f", gpa);
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        SinhVien s = new SinhVien(sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextDouble());
        s.chuanHoaNgaySinh();
        s.chuanHoaTen();
        s.printInformation();
        System.out.println(s);
    }
}