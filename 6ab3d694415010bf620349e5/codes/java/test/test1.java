// package meow;


// Java → JavaScript: class, constructor, field, method, main
class Student {
    private String name;
    public Student(String name) { this.name = name; }
    public String getName() { return this.name; }
}
public class test1 {
    public static void main(String[] args) {
        Student s = new Student("Mai");
        System.out.println("Hello " + s.getName());
    }
}
