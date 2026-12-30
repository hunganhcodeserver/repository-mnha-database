package ke_thua_da_hinh_bai_3_sinh_vien_va_giao_vien;

public class Nguoi {
    private String ten, ngaySinh, diaChi;
    
    public Nguoi(String ten, String ngaySinh, String diaChi){
        this.ten = ten;
        this.ngaySinh = ngaySinh;
        this.diaChi = diaChi;
    }
    
    public void chuanHoaTen(){
        String[] arr = ten.toLowerCase().trim().split("\\s+");
        String res = "";
        for(String x : arr){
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
    
    public String toString(){
        return ten + " " + ngaySinh + " " + diaChi;
    }
}
