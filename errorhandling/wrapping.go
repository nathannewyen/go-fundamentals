package errorhandling

import (
	"errors"
	"fmt"
)

// ErrDatabase is a sentinel error for database failures
var ErrDatabase = errors.New("database error")

// ErrConnection is a sentinel error for connection failures
var ErrConnection = errors.New("connection error")

// QueryDatabase simulates a database query that fails
func QueryDatabase(query string) error {
	// Simulate a connection failure wrapped in a database error
	connectionError := fmt.Errorf("failed to connect to host: %w", ErrConnection)
	return fmt.Errorf("query %q failed: %w", query, connectionError)
}

// DemonstrateWrapping shows error wrapping and unwrapping with errors.Is and errors.As
func DemonstrateWrapping() {
	queryError := QueryDatabase("SELECT * FROM users")
	fmt.Println("Error:", queryError)

	// errors.Is checks if any error in the chain matches
	if errors.Is(queryError, ErrConnection) {
		fmt.Println("Root cause: connection error")
	}

	// errors.As extracts a specific error type from the chain
	var validationError *ValidationError
	testError := fmt.Errorf("wrapped: %w", &ValidationError{Field: "email", Message: "invalid format"})

	if errors.As(testError, &validationError) {
		fmt.Println("Extracted validation error — field:", validationError.Field)
	}
}
