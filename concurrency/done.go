package concurrency

import (
	"fmt"
	"time"
)

// Worker simulates a long-running task that can be cancelled via done channel
func Worker(workerID int, doneChannel <-chan struct{}) {
	ticker := time.NewTicker(200 * time.Millisecond)
	defer ticker.Stop()

	for {
		select {
		case <-doneChannel:
			fmt.Printf("Worker %d: received shutdown signal\n", workerID)
			return
		case <-ticker.C:
			fmt.Printf("Worker %d: doing work...\n", workerID)
		}
	}
}

// DemonstrateDoneChannel shows the done channel pattern for cancellation
func DemonstrateDoneChannel() {
	doneChannel := make(chan struct{})

	// Start three workers
	for workerID := 1; workerID <= 3; workerID++ {
		go Worker(workerID, doneChannel)
	}

	// Let workers run for 500ms
	time.Sleep(500 * time.Millisecond)

	// Signal all workers to stop by closing the channel
	// Closing a channel unblocks all receivers — broadcasts shutdown
	fmt.Println("Sending shutdown signal...")
	close(doneChannel)

	// Give workers time to clean up
	time.Sleep(100 * time.Millisecond)
	fmt.Println("All workers stopped")
}
