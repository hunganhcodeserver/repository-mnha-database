package ke_thua_da_hinh_bai_14_shape_abstract_class;

public class Circle extends Shape{
    
    private double radius;
    
    public Circle(double radius, String color, boolean filled){
        super(color, filled);
        this.radius = radius;
    }
    
    @Override
    public double getArea(){
        return 3.14 * radius * radius;
    }
    
    @Override
    public double getPerimeter(){
        return 3.14 * 2 * radius;
    }
    
    public String toString(){
        return "-----------------------" + "\nRadius : " + String.format("%.2f\n", radius) + super.toString()
            + "Perimeter : " + String.format("%.2f\n", getPerimeter()) + "\n"
            + "\nArea : " + String.format("%.2f", getArea())
            + "\n-----------------------";
    }
}
