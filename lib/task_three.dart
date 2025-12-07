// ignore_for_file: avoid_print

abstract class Shape {
  double area () ;
}

class Circle extends Shape {
  final double _radius ;
  Circle(this._radius) ;
  
  @override
  double area() {
   final double area = _radius*_radius * 3.14 ; 
   return area;
  }

}
void main() {

  Circle circle = Circle(1);
  print(circle.area());
  Rectangle rectangle = Rectangle(2, 3);
  print(rectangle.area());
}
class Rectangle extends Shape {
final double _width ; 
final double _length ; 

Rectangle(this._width, this._length) ;
  @override
  double area() {
double area = _width*_length ;
return area ;
  }}