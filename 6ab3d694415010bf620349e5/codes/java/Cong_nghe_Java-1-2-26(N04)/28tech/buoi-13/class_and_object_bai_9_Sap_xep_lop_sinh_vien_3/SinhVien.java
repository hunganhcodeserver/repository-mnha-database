package class_and_object_bai_9_Sap_xep_lop_sinh_vien_3;

import java.util.*;

public class SinhVien {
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

        ngaySinh = String.format("%02d/%02d/%04d",
                Integer.parseInt(a[0]),
                Integer.parseInt(a[1]),
                Integer.parseInt(a[2]));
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
        System.out.println(this);
    }

    public boolean checkDoB(String s){
        String[] a = s.split("/");
        String[] b = ngaySinh.split("/");

        String tmp1 = a[2] + a[1] + a[0];
        String tmp2 = b[2] + b[1] + b[0];

        return tmp1.compareTo(tmp2) > 0;
    }

    public String getSortedBirth(){
        String[] a = ngaySinh.split("/");
        return a[2] + a[1] + a[0];
    }

    public String getSortedName(){
        String[] a = ten.trim().split("\\s+");
        String res = a[a.length - 1];

        for(int i = 0; i < a.length - 1; i++){
            res += " " + a[i];
        }

        return res;
    }

    @Override
    public String toString(){
        return ma + " " + ten + " " + ngaySinh + " "
                + lop + " " + String.format("%.2f", gpa);
    }

    public static void main(String[] args){
        Scanner sc = new Scanner(System.in);

        int n = Integer.parseInt(sc.nextLine());
        ArrayList<SinhVien> list = new ArrayList<>();

        for(int i = 0; i < n; i++){
            SinhVien s = new SinhVien(
                sc.nextLine(),
                sc.nextLine(),
                sc.nextLine(),
                sc.nextLine(),
                Double.parseDouble(sc.nextLine())
            );

            s.chuanHoaNgaySinh();
            s.chuanHoaTen();
            list.add(s);
        }

        Collections.sort(list, new Comparator<SinhVien>(){
            public int compare(SinhVien x, SinhVien y){
                if(!x.getLop().equals(y.getLop())){
                    return x.getLop().compareTo(y.getLop());
                }

                return x.getSortedName().compareTo(y.getSortedName());
            }
        });

        for(SinhVien x : list){
            System.out.println(x);
        }

        sc.close();
    }
}