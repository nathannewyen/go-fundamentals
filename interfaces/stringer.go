package interfaces

import "fmt"

// Color represents an RGB color that implements fmt.Stringer
type Color struct {
	Red   uint8
	Green uint8
	Blue  uint8
	Name  string
}

// String implements the fmt.Stringer interface for custom print formatting
func (color Color) String() string {
	return fmt.Sprintf("%s (#%02x%02x%02x)", color.Name, color.Red, color.Green, color.Blue)
}

// DemonstrateStringer shows how implementing fmt.Stringer customizes print output
func DemonstrateStringer() {
	colors := []Color{
		{Red: 255, Green: 0, Blue: 0, Name: "Red"},
		{Red: 0, Green: 255, Blue: 0, Name: "Green"},
		{Red: 0, Green: 0, Blue: 255, Name: "Blue"},
		{Red: 255, Green: 165, Blue: 0, Name: "Orange"},
	}

	// fmt.Println automatically calls String() method
	for _, color := range colors {
		fmt.Println(color)
	}
}
