package ke_thua_da_hinh_bai_14_shape_abstract_class;

public class Square extends Rectangle{

    public Square(double width, double length, String color, boolean filled){
        super(width, length, color, filled);
    }

    @Override
    public String toString(){
        return "-----------------------" + "\nSide : " + String.format("%.2f\n", getWidth()) + colorInfo()
            + "\nPerimeter : " + String.format("%.2f", getPerimeter())
            + "\nArea : " + String.format("%.2f", getArea())
            + "\n-----------------------";
    }
}