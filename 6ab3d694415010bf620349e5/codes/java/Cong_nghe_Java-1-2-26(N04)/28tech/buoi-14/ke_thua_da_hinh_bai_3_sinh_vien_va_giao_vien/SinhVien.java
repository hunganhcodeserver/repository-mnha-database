package ke_thua_da_hinh_bai_3_sinh_vien_va_giao_vien;


public class SinhVien extends Nguoi {
    private String maSinhVien, lop;
    private double gpa;
    
    public SinhVien(String maSinhVien, String ten, String ngaySinh, String diaChi, String lop, double gpa){
        super(ten, ngaySinh, diaChi);
        this.maSinhVien = maSinhVien;
        this.lop = lop;
        this.gpa = gpa;
    }
    
    public String toString(){
        return maSinhVien + " " + super.toString() + " " + lop + " " + String.format("%.2f", gpa);
    }
}
