import "shapes.dart";
import "dart:math" as math;

class Circle extends Shape {
  double _radius;
  static const double PI = math.pi;

  Circle(this._radius);

  @override
  double area() {
    return PI * _radius * _radius;
  }
}