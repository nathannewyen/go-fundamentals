package collections

import "fmt"

// FilterSlice returns elements that satisfy the predicate function
func FilterSlice(numbers []int, predicate func(int) bool) []int {
	var filtered []int
	for _, number := range numbers {
		if predicate(number) {
			filtered = append(filtered, number)
		}
	}
	return filtered
}

// MapSlice transforms each element using the transform function
func MapSlice(numbers []int, transform func(int) int) []int {
	mapped := make([]int, len(numbers))
	for index, number := range numbers {
		mapped[index] = transform(number)
	}
	return mapped
}

// ReduceSlice combines all elements into a single value
func ReduceSlice(numbers []int, initial int, accumulator func(int, int) int) int {
	result := initial
	for _, number := range numbers {
		result = accumulator(result, number)
	}
	return result
}

// DemonstrateSliceOperations shows functional-style slice operations
func DemonstrateSliceOperations() {
	numbers := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}

	// Filter even numbers
	isEven := func(n int) bool { return n%2 == 0 }
	evenNumbers := FilterSlice(numbers, isEven)
	fmt.Println("Even numbers:", evenNumbers)

	// Double each number
	double := func(n int) int { return n * 2 }
	doubled := MapSlice(numbers, double)
	fmt.Println("Doubled:", doubled)

	// Sum all numbers
	add := func(a int, b int) int { return a + b }
	total := ReduceSlice(numbers, 0, add)
	fmt.Println("Sum:", total)
}
