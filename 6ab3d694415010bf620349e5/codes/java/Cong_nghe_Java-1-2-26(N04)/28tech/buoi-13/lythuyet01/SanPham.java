//16:23

package lythuyet01;
//Thay đổi: setter
//Truy xuất: getter

public class SanPham {
    private String maSanPham;
    private String tenSanPham;
    private double giaBan;
    
    public SanPham(){
        System.out.println("Ham tao duoc goi!");
        maSanPham = "SP000";
        tenSanPham = "";
        giaBan = 0;
    }
    
    public SanPham(String maSanPham, String tenSanPham, double giaBan){
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.giaBan = giaBan;
    }
    
    public void setGiaBan(double giaBan){
        this.giaBan = giaBan;
    }
    
    public void displayInfor(){
        System.out.println(maSanPham + " " + tenSanPham + " " + giaBan);
    }
    
    public void setMaSanPham(String maMoi){
        maSanPham = maMoi;
    }
    
    public double getGiaBan(){
        return giaBan;
    }
    
    public string getTenSanPham(){
        return tenSanPham;
    }
    
    public static void main(String[] args) {
        SanPham s = new SanPham();
        s.displayInfor();
        s.tenSanPham = "TV";
        s.maSanPham = "TV01";
        s.giaBan = 5000000;
        s.displayInfor();
        //
        SanPham t = new SanPham("SP001", "Quan Jean", 500000);
        t.displayInfor();
    }
}
