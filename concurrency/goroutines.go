package concurrency

import (
	"fmt"
	"sync"
	"time"
)

// PrintNumbers prints numbers with a delay to simulate work
func PrintNumbers(label string, count int, waitGroup *sync.WaitGroup) {
	defer waitGroup.Done() // Signal completion when function returns

	for i := 1; i <= count; i++ {
		fmt.Printf("[%s] %d\n", label, i)
		time.Sleep(100 * time.Millisecond)
	}
}

// DemonstrateGoroutines shows how goroutines run concurrently
func DemonstrateGoroutines() {
	var waitGroup sync.WaitGroup

	// Launch three goroutines that run concurrently
	waitGroup.Add(3)
	go PrintNumbers("goroutine-A", 5, &waitGroup)
	go PrintNumbers("goroutine-B", 5, &waitGroup)
	go PrintNumbers("goroutine-C", 5, &waitGroup)

	// Wait for all goroutines to finish before returning
	waitGroup.Wait()
	fmt.Println("All goroutines completed")
}
