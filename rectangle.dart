import "shapes.dart";

class Rectangle extends Shape {
  double _width;
  double _height;

  Rectangle(this._width, this._height);

  @override
  double area() {
    return _width * _height;
  }
}