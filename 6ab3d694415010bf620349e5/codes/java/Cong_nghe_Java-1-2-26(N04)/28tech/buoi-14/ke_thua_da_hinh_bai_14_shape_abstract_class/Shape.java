package ke_thua_da_hinh_bai_14_shape_abstract_class;

public abstract class Shape {
    private String color;
    private boolean filled;

    public Shape(String color, boolean filled){
        this.color = color;
        this.filled = filled;
    }

    public abstract double getArea();
    public abstract double getPerimeter();

    protected String colorInfo(){
        return "Color : " + color + "\nFilled : " + filled;
    }

    @Override
    public String toString(){
        return "Color : " + color + "\nFilled : " + filled + "\n";
    }
}