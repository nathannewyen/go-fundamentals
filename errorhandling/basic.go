package errorhandling

import (
	"errors"
	"fmt"
	"strconv"
)

// Divide performs safe division and returns an error for division by zero
func Divide(numerator float64, denominator float64) (float64, error) {
	if denominator == 0 {
		return 0, errors.New("cannot divide by zero")
	}
	return numerator / denominator, nil
}

// ParseAge converts a string to an age integer with validation
func ParseAge(input string) (int, error) {
	age, parseError := strconv.Atoi(input)
	if parseError != nil {
		return 0, fmt.Errorf("invalid age format %q: %w", input, parseError)
	}
	if age < 0 || age > 150 {
		return 0, fmt.Errorf("age %d is out of valid range (0-150)", age)
	}
	return age, nil
}

// DemonstrateBasicErrors shows Go's error handling pattern
func DemonstrateBasicErrors() {
	// Successful division
	result, divideError := Divide(10, 3)
	if divideError != nil {
		fmt.Println("Error:", divideError)
		return
	}
	fmt.Printf("10 / 3 = %.2f\n", result)

	// Division by zero
	_, zeroError := Divide(10, 0)
	if zeroError != nil {
		fmt.Println("Error:", zeroError)
	}

	// Valid age
	age, ageError := ParseAge("25")
	if ageError != nil {
		fmt.Println("Error:", ageError)
		return
	}
	fmt.Println("Parsed age:", age)

	// Invalid age
	_, invalidError := ParseAge("abc")
	fmt.Println("Invalid age error:", invalidError)
}
