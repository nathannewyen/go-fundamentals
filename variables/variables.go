package variables

import "fmt"

// DemonstrateVariables shows different ways to declare variables in Go
func DemonstrateVariables() {
	// Explicit type declaration
	var name string = "Go"
	var version int = 1

	// Type inference with var keyword
	var language = "Golang"
	var year = 2009

	// Short variable declaration using :=
	creator := "Robert Griesemer"
	isCompiled := true

	fmt.Println("Language:", name, version)
	fmt.Println("Full name:", language, "since", year)
	fmt.Println("Created by:", creator, "compiled:", isCompiled)
}

// DemonstrateConstants shows how constants work in Go
func DemonstrateConstants() {
	// Typed constants
	const pi float64 = 3.14159
	const maxRetries int = 3

	// Untyped constants — Go infers the type based on usage
	const greeting = "Hello, Go!"
	const daysInWeek = 7

	fmt.Println("Pi:", pi)
	fmt.Println("Max retries:", maxRetries)
	fmt.Println(greeting)
	fmt.Println("Days in week:", daysInWeek)
}
