package functions

import (
	"fmt"
	"strings"
)

// Sum accepts any number of integers and returns their sum
func Sum(numbers ...int) int {
	total := 0
	for _, number := range numbers {
		total += number
	}
	return total
}

// JoinWithSeparator joins strings with a custom separator
func JoinWithSeparator(separator string, parts ...string) string {
	return strings.Join(parts, separator)
}

// Max returns the largest number from a variadic list
func Max(first int, rest ...int) int {
	largest := first
	for _, number := range rest {
		if number > largest {
			largest = number
		}
	}
	return largest
}

// DemonstrateVariadic shows variadic function usage
func DemonstrateVariadic() {
	fmt.Println("Sum:", Sum(1, 2, 3, 4, 5))
	fmt.Println("Sum:", Sum(10, 20))

	fmt.Println("Joined:", JoinWithSeparator(", ", "Go", "is", "great"))
	fmt.Println("Joined:", JoinWithSeparator("-", "2025", "10", "11"))

	fmt.Println("Max:", Max(3, 7, 2, 9, 1))

	// Spread a slice into variadic parameters using ...
	numbers := []int{100, 200, 300}
	fmt.Println("Sum of slice:", Sum(numbers...))
}
