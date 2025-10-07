package interfaces

import (
	"fmt"
	"math"
)

// Shape defines the behavior any geometric shape must implement
type Shape interface {
	Area() float64
	Perimeter() float64
}

// Circle implements the Shape interface
type Circle struct {
	Radius float64
}

// Area calculates the area of the circle
func (circle Circle) Area() float64 {
	return math.Pi * circle.Radius * circle.Radius
}

// Perimeter calculates the circumference of the circle
func (circle Circle) Perimeter() float64 {
	return 2 * math.Pi * circle.Radius
}

// Triangle implements the Shape interface
type Triangle struct {
	SideA float64
	SideB float64
	SideC float64
}

// Area calculates the area using Heron's formula
func (triangle Triangle) Area() float64 {
	semiPerimeter := triangle.Perimeter() / 2
	return math.Sqrt(
		semiPerimeter *
			(semiPerimeter - triangle.SideA) *
			(semiPerimeter - triangle.SideB) *
			(semiPerimeter - triangle.SideC),
	)
}

// Perimeter calculates the sum of all three sides
func (triangle Triangle) Perimeter() float64 {
	return triangle.SideA + triangle.SideB + triangle.SideC
}

// PrintShapeInfo prints area and perimeter for any Shape implementation
func PrintShapeInfo(shape Shape) {
	fmt.Printf("Area: %.2f\n", shape.Area())
	fmt.Printf("Perimeter: %.2f\n", shape.Perimeter())
}

// DemonstrateShapes shows implicit interface satisfaction in Go
func DemonstrateShapes() {
	circle := Circle{Radius: 5}
	triangle := Triangle{SideA: 3, SideB: 4, SideC: 5}

	fmt.Println("Circle:")
	PrintShapeInfo(circle)

	fmt.Println("Triangle:")
	PrintShapeInfo(triangle)
}
