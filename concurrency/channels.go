package concurrency

import "fmt"

// DemonstrateChannels shows basic channel communication between goroutines
func DemonstrateChannels() {
	// Create an unbuffered channel — sender blocks until receiver is ready
	messageChannel := make(chan string)

	// Send a message from a goroutine
	go func() {
		messageChannel <- "Hello from goroutine!"
	}()

	// Receive the message in the main goroutine
	receivedMessage := <-messageChannel
	fmt.Println("Received:", receivedMessage)
}

// DemonstrateBufferedChannels shows channels with a fixed capacity
func DemonstrateBufferedChannels() {
	// Buffered channel can hold up to 3 values before blocking
	numberChannel := make(chan int, 3)

	// Send values without blocking because buffer has capacity
	numberChannel <- 10
	numberChannel <- 20
	numberChannel <- 30

	// Receive all buffered values
	fmt.Println("First:", <-numberChannel)
	fmt.Println("Second:", <-numberChannel)
	fmt.Println("Third:", <-numberChannel)
}

// SumWorker calculates the sum of a slice and sends the result on a channel
func SumWorker(numbers []int, resultChannel chan int) {
	total := 0
	for _, number := range numbers {
		total += number
	}
	resultChannel <- total
}

// DemonstrateChannelCoordination shows using channels to collect results
func DemonstrateChannelCoordination() {
	numbers := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}

	resultChannel := make(chan int, 2)

	// Split work between two goroutines
	midpoint := len(numbers) / 2
	go SumWorker(numbers[:midpoint], resultChannel)
	go SumWorker(numbers[midpoint:], resultChannel)

	// Collect results from both workers
	firstHalfSum := <-resultChannel
	secondHalfSum := <-resultChannel
	totalSum := firstHalfSum + secondHalfSum

	fmt.Println("Total sum:", totalSum)
}
