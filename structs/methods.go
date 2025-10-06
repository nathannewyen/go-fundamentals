package structs

import "fmt"

// Rectangle represents a geometric rectangle
type Rectangle struct {
	Width  float64
	Height float64
}

// Area calculates the area of the rectangle using a value receiver
func (rectangle Rectangle) Area() float64 {
	return rectangle.Width * rectangle.Height
}

// Perimeter calculates the perimeter of the rectangle
func (rectangle Rectangle) Perimeter() float64 {
	return 2 * (rectangle.Width + rectangle.Height)
}

// Scale multiplies both dimensions by a factor using a pointer receiver
// Pointer receiver is needed to modify the original struct
func (rectangle *Rectangle) Scale(factor float64) {
	rectangle.Width *= factor
	rectangle.Height *= factor
}

// DemonstrateMethods shows value receivers vs pointer receivers
func DemonstrateMethods() {
	rect := Rectangle{Width: 10, Height: 5}

	fmt.Println("Rectangle:", rect)
	fmt.Println("Area:", rect.Area())
	fmt.Println("Perimeter:", rect.Perimeter())

	// Scale modifies the original rectangle because it uses a pointer receiver
	rect.Scale(2)
	fmt.Println("After scaling by 2:", rect)
	fmt.Println("New area:", rect.Area())
}
