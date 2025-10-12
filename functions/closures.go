package functions

import "fmt"

// Counter returns a closure that increments and returns a count
func Counter(start int) func() int {
	currentCount := start
	return func() int {
		currentCount++
		return currentCount
	}
}

// Multiplier returns a closure that multiplies input by a fixed factor
func Multiplier(factor int) func(int) int {
	return func(value int) int {
		return value * factor
	}
}

// DemonstrateClosures shows how closures capture and retain state
func DemonstrateClosures() {
	// Each counter has its own independent state
	counterA := Counter(0)
	counterB := Counter(10)

	fmt.Println("Counter A:", counterA()) // 1
	fmt.Println("Counter A:", counterA()) // 2
	fmt.Println("Counter B:", counterB()) // 11
	fmt.Println("Counter A:", counterA()) // 3
	fmt.Println("Counter B:", counterB()) // 12

	// Multiplier closure captures the factor
	double := Multiplier(2)
	triple := Multiplier(3)

	fmt.Println("Double 5:", double(5))  // 10
	fmt.Println("Triple 5:", triple(5))  // 15
}
