import "shapes.dart";

class Triangle extends Shape {
  double _base;
  double _height;

  Triangle(this._base, this._height);

  @override
  double area() {
    return (_base * _height) / 2;
  }
}