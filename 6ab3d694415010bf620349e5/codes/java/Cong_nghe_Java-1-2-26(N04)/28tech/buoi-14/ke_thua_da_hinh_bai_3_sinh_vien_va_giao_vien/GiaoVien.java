package ke_thua_da_hinh_bai_3_sinh_vien_va_giao_vien;

public class GiaoVien extends Nguoi{
    private String ma, khoa;
    private int luong;
    
    public GiaoVien(String ma, String ten, String ngaySinh, String diaChi, String khoa, int luong){
        super(ten, ngaySinh, diaChi);
        this.ma = ma;
        this.khoa = khoa;
        this.luong = luong;
    }
    
    public int getLuong(){
        return luong;
    }
    
    public String toString(){
        return ma + " " + super.toString() + " " + khoa + " " + luong;
    }
}
