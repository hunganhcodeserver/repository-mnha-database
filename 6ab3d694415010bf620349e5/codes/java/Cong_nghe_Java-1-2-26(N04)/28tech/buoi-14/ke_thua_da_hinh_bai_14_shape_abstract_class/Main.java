package ke_thua_da_hinh_bai_14_shape_abstract_class;

import java.util.*;

public class Main {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = Integer.parseInt(sc.nextLine());
        ArrayList<Circle> list1 = new ArrayList<>();
        ArrayList<Rectangle> list2 = new ArrayList<>();
        ArrayList<Square> list3 = new ArrayList<>();
        for(int i = 0; i < n; i++){
            char c = sc.next().charAt(0);
            if(c == 'C'){
                double r = sc.nextDouble();
                String color = sc.next();
                boolean filled = sc.nextBoolean();
                Circle circle = new Circle(r, color, filled);
                list1.add(circle);
            }
            else if(c == 'R'){
                double width = sc.nextDouble();
                double lenght = sc.nextDouble();
                String color = sc.next();
                boolean filled = sc.nextBoolean();
                Rectangle rec = new Rectangle(width, lenght, color, filled);
                list2.add(rec);
            }
            else{
                double side = sc.nextDouble();
                String color = sc.next();
                boolean filled = sc.nextBoolean();
                Square square = new Square(side, side, color, filled);
                list3.add(square);
            }
        }
        System.out.println("Circle : ");
        for(Circle x : list1){
            System.out.println(x);
        }
        System.out.println("Rectangle : ");
        for(Rectangle x : list2){
            System.out.println(x);
        }
        System.out.println("Square : ");
        for(Square x : list3){
            System.out.println(x);
        }
    }
}