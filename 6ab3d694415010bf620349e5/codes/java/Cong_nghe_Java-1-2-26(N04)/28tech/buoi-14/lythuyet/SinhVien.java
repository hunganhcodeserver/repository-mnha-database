package lythuyet;

public class SinhVien extends Nguoi{
    private String maSinhVien;
    private double gpa;
    
    public SinhVien(){
        System.out.println("Ham tao cua lop con!");
        maSinhVien = "SV0000";
        gpa = 1.5;
    }
    
    @Override
    public void printInfor(){
        System.out.println(ten + " " + ngaySinh);
        System.out.println(maSinhVien + " "  + gpa);
    }
    
    public void dangKyHoc(){
        
    }
}