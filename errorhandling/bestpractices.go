package errorhandling

import (
	"errors"
	"fmt"
	"strings"
)

// ProcessingError provides rich context for processing failures
type ProcessingError struct {
	Step    string
	Input   string
	Wrapped error
}

// Error returns the error message string
func (processingErr *ProcessingError) Error() string {
	return fmt.Sprintf("processing failed at step %q for input %q: %v",
		processingErr.Step, processingErr.Input, processingErr.Wrapped)
}

// Unwrap returns the wrapped error for errors.Is and errors.As compatibility
func (processingErr *ProcessingError) Unwrap() error {
	return processingErr.Wrapped
}

// ErrEmptyInput is a sentinel error for empty input validation
var ErrEmptyInput = errors.New("input cannot be empty")

// ProcessData runs a multi-step pipeline with proper error context
func ProcessData(input string) (string, error) {
	// Step 1: Validate input
	if strings.TrimSpace(input) == "" {
		return "", &ProcessingError{
			Step:    "validation",
			Input:   input,
			Wrapped: ErrEmptyInput,
		}
	}

	// Step 2: Transform input
	transformed := strings.ToUpper(strings.TrimSpace(input))

	// Step 3: Verify transformation
	if len(transformed) > 100 {
		return "", &ProcessingError{
			Step:    "verification",
			Input:   input,
			Wrapped: fmt.Errorf("transformed output exceeds max length of 100"),
		}
	}

	return transformed, nil
}

// DemonstrateBestPractices shows idiomatic error handling patterns
func DemonstrateBestPractices() {
	// Process valid input
	output, processError := ProcessData("  hello world  ")
	if processError != nil {
		fmt.Println("Error:", processError)
		return
	}
	fmt.Println("Processed:", output)

	// Process empty input — error wraps ErrEmptyInput
	_, emptyError := ProcessData("   ")
	if emptyError != nil {
		fmt.Println("Error:", emptyError)

		// Check for specific sentinel error through the wrapping chain
		if errors.Is(emptyError, ErrEmptyInput) {
			fmt.Println("Cause: empty input detected")
		}
	}
}
