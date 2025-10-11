package functions

import "fmt"

// DemonstrateDefer shows how defer schedules function calls for cleanup
func DemonstrateDefer() {
	fmt.Println("Start")

	// Deferred calls execute in LIFO order when the function returns
	defer fmt.Println("First defer — runs last")
	defer fmt.Println("Second defer — runs second")
	defer fmt.Println("Third defer — runs first")

	fmt.Println("End")
	// Output order: Start, End, Third, Second, First
}

// ResourceHandler simulates resource acquisition and guaranteed cleanup
func ResourceHandler() {
	fmt.Println("Opening database connection")
	defer fmt.Println("Closing database connection") // Always runs on return

	fmt.Println("Opening file handle")
	defer fmt.Println("Closing file handle") // Always runs on return

	fmt.Println("Processing data...")
	fmt.Println("Processing complete")
}

// DemonstrateDeferCleanup shows defer for resource management
func DemonstrateDeferCleanup() {
	ResourceHandler()
}
