package concurrency

import (
	"fmt"
	"time"
)

// DemonstrateSelect shows the select statement for multiplexing channels
func DemonstrateSelect() {
	fastChannel := make(chan string)
	slowChannel := make(chan string)

	// Fast responder — completes in 100ms
	go func() {
		time.Sleep(100 * time.Millisecond)
		fastChannel <- "fast response"
	}()

	// Slow responder — completes in 500ms
	go func() {
		time.Sleep(500 * time.Millisecond)
		slowChannel <- "slow response"
	}()

	// Select receives from whichever channel is ready first
	for i := 0; i < 2; i++ {
		select {
		case fastMessage := <-fastChannel:
			fmt.Println("Received:", fastMessage)
		case slowMessage := <-slowChannel:
			fmt.Println("Received:", slowMessage)
		}
	}
}

// DemonstrateTimeout shows how to use select with a timeout
func DemonstrateTimeout() {
	resultChannel := make(chan string)

	// Simulate slow work that takes 2 seconds
	go func() {
		time.Sleep(2 * time.Second)
		resultChannel <- "completed"
	}()

	// Wait for result but timeout after 500ms
	select {
	case result := <-resultChannel:
		fmt.Println("Got result:", result)
	case <-time.After(500 * time.Millisecond):
		fmt.Println("Timed out waiting for result")
	}
}
