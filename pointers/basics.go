package pointers

import "fmt"

// DemonstratePointers shows pointer declaration, dereferencing, and usage
func DemonstratePointers() {
	// A pointer holds the memory address of a value
	value := 42
	pointerToValue := &value // & gets the address of value

	fmt.Println("Value:", value)
	fmt.Println("Pointer address:", pointerToValue)
	fmt.Println("Dereferenced pointer:", *pointerToValue) // * reads the value at the address

	// Modifying through the pointer changes the original value
	*pointerToValue = 100
	fmt.Println("After pointer modification:", value)
}

// SwapValues swaps two integers using pointers
func SwapValues(first *int, second *int) {
	*first, *second = *second, *first
}

// DemonstrateSwap shows pointer parameters for modifying caller's variables
func DemonstrateSwap() {
	left := 10
	right := 20

	fmt.Println("Before swap:", left, right)
	SwapValues(&left, &right)
	fmt.Println("After swap:", left, right)
}
