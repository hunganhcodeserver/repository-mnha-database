/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package csdl;

/**
 *
 * @author ADMIN
 */
import java.sql.*;
import java.util.*;
public class Csdl {

    public static Connection getConnection(String dbURL, String userName,
            String password) {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(dbURL, userName, password);
            
        } catch (Exception ex) {
            
            ex.printStackTrace();
        }
        return conn;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        String url = "jdbc:mysql://localhost:3306/thuchanh2";
        String username = "root";
        String password = "Bien@202002";
        while (true) {
            System.out.println("1. Tìm chuyến bay");
            System.out.println("2. Đặt chỗ");
            System.out.println("3. Xem thông tin");
            System.out.print("Mời bạn chọn:");
            int chon;
            chon = Integer.parseInt(sc.nextLine());
            switch (chon) {
                case 1:
                    String ans = "";
                    try {
                        Connection conn = getConnection(url, username, password);
                        Statement statement = conn.createStatement();
                        System.out.println("Điểm xuất phát");
                        String origin_city = sc.nextLine();
                        System.out.println("Điểm đến");
                        String dest_city = sc.nextLine();
                        String sql = "select * from flights where origin_city  = '" + origin_city + "' and dest_city = '" + dest_city +"'";
                        
                        ResultSet resultSet = statement.executeQuery(sql);
                        while (resultSet.next()) {
                            ans += "Mã chuyến bay " + resultSet.getInt(1) +
                                    " Ngày " + resultSet.getInt(4) + 
                                    " Tháng " + resultSet.getInt(3) + 
                                    " Năm " + resultSet.getInt(2) + "\n";
                        }
                        System.out.println(ans);

                        conn.close();
                    } catch (Exception e) {
                        System.out.println(e);
                    }
                    break;
                case 2:
                    String ans2 = "";
                    try {
                        Connection conn = getConnection(url, username, password);
                        Statement statement = conn.createStatement();
                        System.out.println("Mời nhập mã khách hàng:");
                        String cid = sc.nextLine();
                        cid = cid + ", ";
                        System.out.println("Mời nhập mã chuyến bay:");
                        String fid = sc.nextLine();
                        fid = fid + ", ";
                        System.out.println("Mời nhập tên:");
                        String name = sc.nextLine();
                        name = "'" + name + "', ";
                        System.out.println("Mời nhập tuổi:");
                        String age = sc.nextLine();
                        age = age + ", ";
                        System.out.println("Mời nhập địa chỉ:");
                        String add = sc.nextLine();
                        add = "'" + add + "', ";
                        System.out.println("Mời nhập số ghế ngồi cần đặt:");
                        String ghe = sc.nextLine();
                        ghe = ghe;
                        ans2 = "INSERT INTO CUSTOMER VALUE(" + cid +  name + age + add + fid + ghe + ");";
     
                        statement.executeUpdate(ans2);
                        
                        conn.close();
                    } catch (Exception e) {
                        System.out.println("Đặt chỗ không thành công!");
                        System.out.println(e);
                    }
                    System.out.println("Đặt chỗ thành công!");
                    break;
                case 3:
                    String ans3 = "";
                    try {
                        Connection conn = getConnection(url, username, password);
                        Statement statement = conn.createStatement();
                        System.out.println("Mời nhập mã khách hàng:");
                        String cid = sc.nextLine();
                        String sql3 = "SELECT * FROM CUSTOMER WHERE cid = " + cid;
                       
                        ResultSet resultSet = statement.executeQuery(sql3);
                        while (resultSet.next()) {
                            ans3 += "Mã khách hàng: " + resultSet.getInt(1) +
                                    " Mã chuyến bay: " + resultSet.getInt(5) + 
                                    " Tên: " + resultSet.getString(2) + 
                                    " Tuổi: " + resultSet.getInt(3) + 
                                    " Địa chỉ: " + resultSet.getString(4) +
                                    " Số ghế: " + resultSet.getInt(6)+ "\n";
                        }
                        System.out.println(ans3);
                        
                        conn.close();
                    } catch (Exception e) {
                 
                        System.out.println(e);
                    }
                    
                    break;
                default:
                    break;
            }
        }
    }
}
