import "dart:io";
import "shapes.dart";
import "circle.dart";
import "rectangle.dart";
import "triangle.dart";

void main() {
  List<Shape> shapes = [];

  while(true) {
    print("\n[1] Circle");
    print("[2] Rectangle");
    print("[3] Triangle");
    print("[4] Show All Areas");
    print("[0] Exit");
    stdout.write("Your choice: ");
    String choice = stdin.readLineSync() ?? "";

    switch(choice) {
      case '1':
        stdout.write("\nEnter radius: ");
        String radIn = stdin.readLineSync() ?? "";
        double radius = double.tryParse(radIn) ?? 0;

        if (radius <= 0) {
          print("Invalid radius.");
          break;
        }

        var circ = Circle(radius);
        shapes.add(circ);
        print("Area of circle with a radius of $radius is ${circ.area().toStringAsFixed(2)}");
        break;

      case '2':
        stdout.write("Enter width: ");
        String widthIn = stdin.readLineSync () ?? "";
        double width = double.tryParse(widthIn) ?? 0;

        stdout.write("Enter height: ");
        String heightIn = stdin.readLineSync() ?? "";
        double height = double.tryParse(heightIn) ?? 0;

        if (width <= 0 || height <= 0) {
          print("Invalid dimensions.");
          break;
        }

        var rect = Rectangle(width, height);
        shapes.add(rect);
        print("Area of rectangle with a widht of $width and height of $height is ${rect.area().toStringAsFixed(2)}");
        break;

      case '3':
        stdout.write("Enter base: ");
        String baseIn = stdin.readLineSync() ?? "";
        double base = double.tryParse(baseIn) ?? 0;

        stdout.write("Enter height: ");
        String heightIn = stdin.readLineSync() ?? "";
        double height = double.tryParse(heightIn) ?? 0;

        if (base <= 0 || height <= 0) {
          print("Invalid dimensions.");
          break;
        }

        var tri = Triangle(base, height);
        shapes.add(tri);
        print("Area of triangle with a base of $base and height of $height is ${tri.area().toStringAsFixed(2)}");
        break;

      case '4':
        if (shapes.isEmpty) {
          print("No shapes added yet.");
          break;
        } else {
          for (var shape in shapes) {
            print("Area of ${shape.runtimeType}: ${shape.area().toStringAsFixed(2)}");
          }
        }
        break;
      
      case '0':
        print("Goodbye.");
        return;

      default:
        print("Invalid choice.");
        break;
    }
  }
}