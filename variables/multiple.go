package variables

import "fmt"

// DemonstrateMultipleAssignment shows Go's multiple assignment features
func DemonstrateMultipleAssignment() {
	// Multiple variable declaration in one statement
	var firstName, lastName string = "John", "Doe"
	fmt.Println("Name:", firstName, lastName)

	// Multiple short declarations
	age, city, isActive := 30, "New York", true
	fmt.Println("Age:", age, "City:", city, "Active:", isActive)

	// Variable swapping without a temporary variable
	left := 10
	right := 20
	fmt.Println("Before swap:", left, right)
	left, right = right, left
	fmt.Println("After swap:", left, right)
}

// DemonstrateGroupedDeclarations shows var blocks for organizing declarations
func DemonstrateGroupedDeclarations() {
	// Grouped variable declarations using var block
	var (
		projectName    string = "go-fundamentals"
		projectVersion int    = 1
		isStable       bool   = true
	)

	fmt.Println("Project:", projectName)
	fmt.Println("Version:", projectVersion)
	fmt.Println("Stable:", isStable)
}
