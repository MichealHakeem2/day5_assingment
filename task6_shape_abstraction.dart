import 'dart:math';

abstract class Shape {
  double getArea();
  double getPerimeter();
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double getArea() {
    return pi * radius * radius;
  }

  @override
  double getPerimeter() {
    return 2 * pi * radius;
  }
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double getArea() {
    return width * height;
  }

  @override
  double getPerimeter() {
    return 2 * (width + height);
  }
}

class Triangle extends Shape {
  double side1;
  double side2;
  double side3;

  Triangle(this.side1, this.side2, this.side3);

  @override
  double getArea() {
    double s = (side1 + side2 + side3) / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  @override
  double getPerimeter() {
    return side1 + side2 + side3;
  }
}

void main() {
  Circle c = Circle(5.0);
  Rectangle r = Rectangle(4.0, 6.0);
  Triangle t = Triangle(3.0, 4.0, 5.0);

  print("Circle Area: ${c.getArea()}, Perimeter: ${c.getPerimeter()}");
  print("Rectangle Area: ${r.getArea()}, Perimeter: ${r.getPerimeter()}");
  print("Triangle Area: ${t.getArea()}, Perimeter: ${t.getPerimeter()}");
}
