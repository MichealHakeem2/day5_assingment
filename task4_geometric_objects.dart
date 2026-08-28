import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject([this.color = "white", this.filled = false]);

  @override
  String toString() {
    return "GeometricObject: color = $color, filled = $filled";
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle([this.side1 = 1.0, this.side2 = 1.0, this.side3 = 1.0]);

  Triangle.withDetails(this.side1, this.side2, this.side3, String color, bool filled)
      : super(color, filled);

  double getArea() {
    double s = (side1 + side2 + side3) / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  @override
  String toString() {
    return "Triangle: side1 = $side1, side2 = $side2, side3 = $side3";
  }
}

class Rectangle extends GeometricObject {
  double width;
  double height;

  Rectangle([this.width = 1.0, this.height = 1.0]);

  Rectangle.withDetails(this.width, this.height, String color, bool filled)
      : super(color, filled);

  double getArea() {
    return width * height;
  }

  double getPerimeter() {
    return 2 * (width + height);
  }

  @override
  String toString() {
    return "Rectangle: height = $height, width = $width";
  }
}

void main() {
  GeometricObject obj = GeometricObject("red", true);
  print(obj.toString());

  Triangle t1 = Triangle();
  Triangle t2 = Triangle(3.0, 4.0, 5.0);
  print(t1.toString());
  print(t2.toString());
  print("Triangle area: ${t2.getArea()}");
  print("Triangle perimeter: ${t2.getPerimeter()}");

  Rectangle r1 = Rectangle();
  Rectangle r2 = Rectangle.withDetails(10.0, 5.0, "blue", true);
  print(r1.toString());
  print(r2.toString());
  print("Rectangle area: ${r2.getArea()}");
  print("Rectangle perimeter: ${r2.getPerimeter()}");
}
