package collections

import "fmt"

// RemoveAtIndex removes an element from a slice at the given index
func RemoveAtIndex(slice []string, index int) []string {
	// Create a new slice to avoid modifying the original's underlying array
	result := make([]string, 0, len(slice)-1)
	result = append(result, slice[:index]...)
	result = append(result, slice[index+1:]...)
	return result
}

// InsertAtIndex inserts an element into a slice at the given index
func InsertAtIndex(slice []string, index int, value string) []string {
	result := make([]string, 0, len(slice)+1)
	result = append(result, slice[:index]...)
	result = append(result, value)
	result = append(result, slice[index:]...)
	return result
}

// DemonstrateSliceModifications shows copy, remove, and insert operations
func DemonstrateSliceModifications() {
	original := []string{"a", "b", "c", "d", "e"}

	// Copy a slice to create an independent copy
	copied := make([]string, len(original))
	copy(copied, original)

	// Modify copied slice — original is unaffected
	copied[0] = "z"
	fmt.Println("Original:", original)
	fmt.Println("Copied:", copied)

	// Remove element at index 2
	afterRemove := RemoveAtIndex(original, 2)
	fmt.Println("After removing index 2:", afterRemove)

	// Insert element at index 1
	afterInsert := InsertAtIndex(original, 1, "X")
	fmt.Println("After inserting X at index 1:", afterInsert)
}
