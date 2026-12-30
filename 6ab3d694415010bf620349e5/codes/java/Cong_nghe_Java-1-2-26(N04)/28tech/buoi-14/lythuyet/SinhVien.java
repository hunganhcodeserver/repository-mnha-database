package lythuyet;

public class SinhVien extends Nguoi{
    private String maSinhVien;
    private double gpa;
    
    public SinhVien(){
        System.out.println("Ham tao cua lop con!");
        maSinhVien = "SV0000";
        gpa = 1.5;
    }
    
    public SinhVien(String maSinhVien, double gpa, String ten, String ngaySinh){
        super(ten, ngaySinh); //Gọi hàm tạo của lớp cha
        this.maSinhVien = maSinhVien;
        this.gpa = gpa;
    }
    
    @Override
    public void printInfor(){
        super.printInfor();
        System.out.println(maSinhVien + " "  + gpa);
    }
    
    public void dangKyHoc(){
        
    }
}