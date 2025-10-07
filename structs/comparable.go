package structs

import "fmt"

// Point represents a 2D coordinate
type Point struct {
	X int
	Y int
}

// DemonstrateComparable shows struct comparison and usage as map keys
func DemonstrateComparable() {
	// Structs with comparable fields can be compared with ==
	pointA := Point{X: 1, Y: 2}
	pointB := Point{X: 1, Y: 2}
	pointC := Point{X: 3, Y: 4}

	fmt.Println("A == B:", pointA == pointB) // true
	fmt.Println("A == C:", pointA == pointC) // false

	// Comparable structs can be used as map keys
	pointLabels := map[Point]string{
		{X: 0, Y: 0}: "origin",
		{X: 1, Y: 0}: "unit-x",
		{X: 0, Y: 1}: "unit-y",
	}

	targetPoint := Point{X: 0, Y: 0}
	label := pointLabels[targetPoint]
	fmt.Println("Label for origin:", label)
}
