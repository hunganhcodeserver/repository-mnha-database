package ke_thua_da_hinh_bai_14_shape_abstract_class;

public class Circle extends Shape{
    
    private double radius;
    
    public Circle(double radius, String color, boolean filled){
        super(color, filled);
        this.radius = radius;
    }
    
    @Override
    public double getArea(){
        
    }
    
    @Override
    public double getPrimeter(){
        
    }
    
}
