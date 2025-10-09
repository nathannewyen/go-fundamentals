package concurrency

import "fmt"

// Producer sends values to a send-only channel
func Producer(outputChannel chan<- int, count int) {
	for i := 0; i < count; i++ {
		outputChannel <- i * i // Send squares
	}
	close(outputChannel)
}

// Consumer reads values from a receive-only channel
func Consumer(inputChannel <-chan int) []int {
	var collectedValues []int
	// Range over channel until it's closed
	for value := range inputChannel {
		collectedValues = append(collectedValues, value)
	}
	return collectedValues
}

// DemonstrateDirections shows directional channels for type safety
func DemonstrateDirections() {
	// Bidirectional channel passed to functions with restricted directions
	dataChannel := make(chan int)

	go Producer(dataChannel, 5)
	results := Consumer(dataChannel)

	fmt.Println("Received squares:", results)
}
