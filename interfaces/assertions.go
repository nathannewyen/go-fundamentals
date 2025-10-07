package interfaces

import "fmt"

// PrintValue handles any type using empty interface and type assertions
func PrintValue(value interface{}) {
	// Type switch determines the concrete type at runtime
	switch concreteValue := value.(type) {
	case int:
		fmt.Printf("Integer: %d\n", concreteValue)
	case string:
		fmt.Printf("String: %q\n", concreteValue)
	case bool:
		fmt.Printf("Boolean: %t\n", concreteValue)
	case []int:
		fmt.Printf("Int slice: %v\n", concreteValue)
	default:
		fmt.Printf("Unknown type: %v\n", concreteValue)
	}
}

// DemonstrateTypeAssertions shows type switches and type assertions
func DemonstrateTypeAssertions() {
	// Empty interface can hold any value
	var values []interface{} = []interface{}{
		42,
		"hello",
		true,
		[]int{1, 2, 3},
	}

	for _, value := range values {
		PrintValue(value)
	}

	// Safe type assertion using comma-ok pattern
	var anything interface{} = "Go is great"
	stringValue, isString := anything.(string)
	if isString {
		fmt.Println("Successfully asserted string:", stringValue)
	}

	// This assertion would fail safely with comma-ok
	_, isInt := anything.(int)
	fmt.Println("Is int?", isInt) // false
}
