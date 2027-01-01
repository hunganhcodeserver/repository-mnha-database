package ke_thua_da_hinh_bai_14_shape_abstract_class;

public class Shape {
    private String color;
    private boolean filled;
    
    public Shape(String color, boolean filled){
        this.color = color;
        this.filled = filled;
    }
    
    public abstract double getArea();
    public abstract double getPrimeter();
}
