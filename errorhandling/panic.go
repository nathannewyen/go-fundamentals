package errorhandling

import "fmt"

// SafeDivide uses recover to handle panic from unexpected division errors
func SafeDivide(numerator int, denominator int) (result int, err error) {
	// Deferred function runs even if panic occurs
	defer func() {
		recovered := recover()
		if recovered != nil {
			err = fmt.Errorf("recovered from panic: %v", recovered)
		}
	}()

	// This would panic if denominator is 0 for integer division
	return numerator / denominator, nil
}

// MustParse panics when parsing fails — used for values that must be valid
func MustParse(value string) int {
	validValues := map[string]int{
		"one":   1,
		"two":   2,
		"three": 3,
	}

	parsed, exists := validValues[value]
	if !exists {
		panic(fmt.Sprintf("MustParse: unknown value %q", value))
	}
	return parsed
}

// DemonstratePanicRecover shows when to use panic/recover vs error returns
func DemonstratePanicRecover() {
	// SafeDivide recovers from panic gracefully
	result, divideError := SafeDivide(10, 0)
	if divideError != nil {
		fmt.Println("Safe divide error:", divideError)
	} else {
		fmt.Println("Result:", result)
	}

	// Successful safe divide
	result, divideError = SafeDivide(10, 3)
	if divideError != nil {
		fmt.Println("Error:", divideError)
		return
	}
	fmt.Println("10 / 3 =", result)

	// MustParse works for valid values
	fmt.Println("Parsed:", MustParse("two"))
}
