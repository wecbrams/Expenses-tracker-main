interface MyInterface
{
    public void method1();
    public void method2();
}
class Main implements MyInterface
{
    public void method1()
    {
        System.out.println("Implementaion of method1");
    }
    public void method2()
    {
        System.out.println("Implementaion of method1");
    }
    public static void main(String[] args) {
        MyInterface obj = new Main();
        obj.method1();
        obj.method2();
    }
}