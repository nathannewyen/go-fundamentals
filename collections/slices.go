package collections

import "fmt"

// DemonstrateSlices shows slice creation, appending, and slicing operations
func DemonstrateSlices() {
	// Create a slice using a literal
	fruits := []string{"apple", "banana", "cherry"}
	fmt.Println("Fruits:", fruits)
	fmt.Println("Length:", len(fruits), "Capacity:", cap(fruits))

	// Append elements — may allocate new underlying array if capacity exceeded
	fruits = append(fruits, "date", "elderberry")
	fmt.Println("After append:", fruits)
	fmt.Println("Length:", len(fruits), "Capacity:", cap(fruits))

	// Slice a slice — creates a view into the same underlying array
	firstTwo := fruits[:2]
	lastTwo := fruits[len(fruits)-2:]
	fmt.Println("First two:", firstTwo)
	fmt.Println("Last two:", lastTwo)
}

// DemonstrateSliceMake shows creating slices with make
func DemonstrateSliceMake() {
	// make([]T, length, capacity) — preallocate for known sizes
	scores := make([]int, 0, 10)
	fmt.Println("Empty scores — length:", len(scores), "capacity:", cap(scores))

	// Append values to the preallocated slice
	for i := 1; i <= 5; i++ {
		scores = append(scores, i*10)
	}
	fmt.Println("Scores:", scores)
	fmt.Println("Length:", len(scores), "Capacity:", cap(scores))
}
