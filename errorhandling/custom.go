package errorhandling

import "fmt"

// ValidationError represents a field validation failure
type ValidationError struct {
	Field   string
	Message string
}

// Error implements the error interface for ValidationError
func (validationErr *ValidationError) Error() string {
	return fmt.Sprintf("validation failed for %s: %s", validationErr.Field, validationErr.Message)
}

// NotFoundError represents a missing resource
type NotFoundError struct {
	ResourceType string
	ResourceID   string
}

// Error implements the error interface for NotFoundError
func (notFoundErr *NotFoundError) Error() string {
	return fmt.Sprintf("%s with ID %q not found", notFoundErr.ResourceType, notFoundErr.ResourceID)
}

// ValidateUsername checks if a username meets requirements
func ValidateUsername(username string) error {
	if len(username) < 3 {
		return &ValidationError{
			Field:   "username",
			Message: "must be at least 3 characters",
		}
	}
	if len(username) > 20 {
		return &ValidationError{
			Field:   "username",
			Message: "must be 20 characters or fewer",
		}
	}
	return nil
}

// FindUser simulates looking up a user by ID
func FindUser(userID string) (string, error) {
	// Simulated user database
	users := map[string]string{
		"1": "Alice",
		"2": "Bob",
	}

	username, exists := users[userID]
	if !exists {
		return "", &NotFoundError{
			ResourceType: "User",
			ResourceID:   userID,
		}
	}
	return username, nil
}

// DemonstrateCustomErrors shows custom error types in action
func DemonstrateCustomErrors() {
	// Validation error
	validationError := ValidateUsername("ab")
	if validationError != nil {
		fmt.Println("Validation:", validationError)
	}

	// Not found error
	_, notFoundError := FindUser("999")
	if notFoundError != nil {
		fmt.Println("Lookup:", notFoundError)
	}

	// Successful lookup
	username, lookupError := FindUser("1")
	if lookupError != nil {
		fmt.Println("Error:", lookupError)
		return
	}
	fmt.Println("Found user:", username)
}
