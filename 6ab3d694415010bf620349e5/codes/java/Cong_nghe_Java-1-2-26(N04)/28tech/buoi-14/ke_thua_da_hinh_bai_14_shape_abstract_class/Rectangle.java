package ke_thua_da_hinh_bai_14_shape_abstract_class;

public class Rectangle extends Shape{
    private double width, length;
    
    public Rectangle(double width, double length, String color, boolean filled){
        super(color, filled);
        this.width = width;
        this.length = length;
    }
    
    @Override
    public double getArea(){
        return width * length;
    }
    
    @Override
    public double getPerimeter(){
        return 2 * (width + length);
    }
    
    public double getWidth(){
        return width;
    }
    
    public String toString(){
        return "-----------------------" + "\nWidth : " + String.format("%.2f\n", width) + super.toString()
            + "\nLength : " + String.format("%.2f\n", length) + "\n"
            + "\nArea : " + String.format("%.2f", getArea())
            + "\n-----------------------";
    }
}
