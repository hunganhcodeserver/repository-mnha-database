package class_and_object_bai_10_Danh_sach_hoc_bong;

import java.util.*;

public class SinhVien{
    private String ma, ten, ngaySinh, lop;
    private double gpa;
    private int point;
    
    public SinhVien(String ma, String ten, String ngaySinh, String lop, double gpa, int point){
        this.ma = ma;
        this.ten = ten;
        this.ngaySinh = ngaySinh;
        this.lop = lop;
        this.gpa = gpa;
        this.point = point;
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
    
    public double getGpa(){
        return gpa;
    }
    
    public String getMa(){
        return ma;
    }
    
    public String getLop(){
        return lop;
    }
    
    public void printInformation(){
        System.out.println(ma + " " + ten + " " + ngaySinh + " " + lop + " " + String.format("%.2f", gpa));
    }
    
    public boolean checkDoB(String s){
        //20/08/1999 => 1999 08 20
        //30/07/2002 => 2002 07 30
        String[] a = s.split("/");
        String[] b = ngaySinh.split("/");
        String tmp1 = a[2] + " " + a[1] + a[0];
        String tmp2 = b[2] + " " + b[1] + b[0];
        return tmp1.compareTo(tmp2) > 0;
    }
    
    public String getSortedBirth(){
        String[] a = ngaySinh.split("/");
        return a[2] + a[1] + a[0];
    }
    
    public int getPoint(){
        return point;
    }
    
    @Override
    public String toString(){
        return ma + " " + ten + " " + ngaySinh + " " + lop + " " + String.format("%.2f", gpa) + " " + point;
    }
    
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = Integer.parseInt(sc.nextLine());
        ArrayList<SinhVien> list = new ArrayList<>();
        for(int i = 0; i < n; i++){
            SinhVien s = new SinhVien(sc.nextLine(), sc.nextLine(), sc.nextLine(), sc.nextLine(), 
                                                        sc.nextDouble(), sc.nextInt());
            sc.nextLine();
            s.chuanHoaNgaySinh();
            s.chuanHoaTen();
            list.add(s);
        }
        
        // // Collections.sort(list, new Comparator<SinhVien>(){
        // //     public int compare(SinhVien x, SinhVien y){
        // //         if(x.getGpa() != y.getGpa()){
        // //             return Double.compare(y.getGpa(), x.getGpa());
        // //         }
        // //         else {
        // //             return x.getMa().compareTo(y.getMa());
        // //         }
        // //     }
        // // });
        
        // // for(SinhVien x : list){
        // //     if(x.getLop().equals("CNTT1"))
        // //         System.out.println(x);
        // // }
        // // for(SinhVien x : list){
        // //     if(x.checkDoB("30/07/2002"))
        // //         System.out.println(x);
        // // }
        
        // Collections.sort(list, new Comparator<SinhVien>(){
        //     public int compare(SinhVien x, SinhVien y){
        //         if(!x.getSortedBirth().equals(y.getSortedBirth())){
        //             return x.getSortedBirth().compareTo(y.getSortedBirth());
        //         }
        //         return x.getMa().compareTo(y.getMa());
        //     }
        // });
        
        Collections.sort(list, new Comparator<SinhVien>(){
            public int compare(SinhVien x, SinhVien y){
                if(x.getGpa() != y.getGpa()){
                    return Double.compare(y.getGpa(), x.getGpa());
                }
                return Integer.compare(y.getPoint(), x.getPoint());
            }
        });
        
        for(SinhVien x : list){
            System.out.println(x);
        }
    }
}