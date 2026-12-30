package lythuyet;

public class Nguoi {
    
    private String ten, ngaySinh;
    
    public Nguoi(){
        System.out.println("Ham tao cua lop cha!");
        ten = "Nguyen Van Nam";
        ngaySinh = "22/12/2002";
    }
    
    public void printInfor(){
        System.out.println(ten + " " + ngaySinh);
        System.out.println(maSinhVien + " "  + gpa);
    }
}
