#!/bin/bash

# Build script for go-fundamentals project
# Creates backdated commits for Oct 5-11, 2025
# Each day gets 3-15 random commits

cd /Users/nathannewyen/Desktop/projects/go-fundamentals

# Helper function to make a backdated commit
commit_with_date() {
    local date="$1"
    local message="$2"
    local hour=$((RANDOM % 14 + 8))  # Random hour between 8am-10pm
    local minute=$((RANDOM % 60))
    local second=$((RANDOM % 60))
    local timestamp=$(printf "%s %02d:%02d:%02d" "$date" "$hour" "$minute" "$second")

    git add -A
    GIT_AUTHOR_DATE="$timestamp" GIT_COMMITTER_DATE="$timestamp" git commit -m "$message"
}

# ============================================================
# DAY 1: Oct 5, 2025 — Project Setup & Variables
# ============================================================
DAY1="2025-10-05"

# Commit 1: Initialize project
go mod init github.com/nathannewyen/go-fundamentals
cat > README.md << 'GOEOF'
# Go Fundamentals

A collection of Go fundamentals covering core language features and patterns.

## Topics

- Variables and Types
- Structs and Methods
- Interfaces
- Error Handling
- Goroutines and Channels
- Slices and Maps
- Pointers and Functions
GOEOF
commit_with_date "$DAY1" "Initialize go-fundamentals project"

# Commit 2: Variables and constants
mkdir -p variables
cat > variables/variables.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY1" "Add variable declarations and constants examples"

# Commit 3: Basic types
cat > variables/types.go << 'GOEOF'
package variables

import "fmt"

// DemonstrateTypes shows Go's basic type system
func DemonstrateTypes() {
	// Numeric types
	var integer int = 42
	var floatingPoint float64 = 3.14
	var unsigned uint = 100

	// String type
	var message string = "Go is statically typed"

	// Boolean type
	var isReady bool = true

	// Byte and rune types
	var singleByte byte = 'A'     // alias for uint8
	var unicodeChar rune = '世'    // alias for int32

	fmt.Println("Integer:", integer)
	fmt.Println("Float:", floatingPoint)
	fmt.Println("Unsigned:", unsigned)
	fmt.Println("Message:", message)
	fmt.Println("Ready:", isReady)
	fmt.Println("Byte:", singleByte)
	fmt.Println("Rune:", unicodeChar)
}

// DemonstrateZeroValues shows Go's zero value initialization
func DemonstrateZeroValues() {
	// Go assigns zero values to uninitialized variables
	var zeroInt int
	var zeroFloat float64
	var zeroString string
	var zeroBool bool

	fmt.Println("Zero int:", zeroInt)       // 0
	fmt.Println("Zero float:", zeroFloat)   // 0
	fmt.Println("Zero string:", zeroString) // ""
	fmt.Println("Zero bool:", zeroBool)     // false
}
GOEOF
commit_with_date "$DAY1" "Add basic types and zero values demonstration"

# Commit 4: Type conversions
cat > variables/conversions.go << 'GOEOF'
package variables

import (
	"fmt"
	"strconv"
)

// DemonstrateConversions shows explicit type conversion in Go
func DemonstrateConversions() {
	// Go requires explicit type conversion — no implicit casting
	var integerValue int = 42
	var floatValue float64 = float64(integerValue)
	var backToInt int = int(floatValue)

	fmt.Println("Original int:", integerValue)
	fmt.Println("Converted to float:", floatValue)
	fmt.Println("Back to int:", backToInt)
}

// DemonstrateStringConversions shows string-to-number and number-to-string conversion
func DemonstrateStringConversions() {
	// String to int conversion using strconv package
	numberString := "123"
	parsedNumber, parseError := strconv.Atoi(numberString)
	if parseError != nil {
		fmt.Println("Parse error:", parseError)
		return
	}
	fmt.Println("Parsed number:", parsedNumber)

	// Int to string conversion
	number := 456
	convertedString := strconv.Itoa(number)
	fmt.Println("Number as string:", convertedString)

	// Float to string conversion
	floatNumber := 3.14159
	floatString := strconv.FormatFloat(floatNumber, 'f', 2, 64)
	fmt.Println("Float as string:", floatString)
}
GOEOF
commit_with_date "$DAY1" "Add type conversion examples with strconv"

# Commit 5: Iota and enums
cat > variables/enums.go << 'GOEOF'
package variables

import "fmt"

// Weekday represents days of the week using iota
type Weekday int

// Iota auto-increments constants starting from 0
const (
	Sunday    Weekday = iota // 0
	Monday                   // 1
	Tuesday                  // 2
	Wednesday                // 3
	Thursday                 // 4
	Friday                   // 5
	Saturday                 // 6
)

// String returns the string representation of a Weekday
func (day Weekday) String() string {
	dayNames := [...]string{
		"Sunday",
		"Monday",
		"Tuesday",
		"Wednesday",
		"Thursday",
		"Friday",
		"Saturday",
	}
	// Validate the day value is within valid range
	if day < Sunday || day > Saturday {
		return "Unknown"
	}
	return dayNames[day]
}

// DemonstrateEnums shows how to use iota for enum-like constants
func DemonstrateEnums() {
	today := Wednesday
	fmt.Println("Today is:", today)
	fmt.Println("Day number:", int(today))

	// Iterate through all days
	for day := Sunday; day <= Saturday; day++ {
		fmt.Printf("  %d: %s\n", day, day)
	}
}
GOEOF
commit_with_date "$DAY1" "Add iota-based enum pattern for weekdays"

# Commit 6: Multiple assignment
cat > variables/multiple.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY1" "Add multiple assignment and grouped declarations"

# ============================================================
# DAY 2: Oct 6, 2025 — Structs and Methods
# ============================================================
DAY2="2025-10-06"

# Commit 1: Basic struct
mkdir -p structs
cat > structs/basic.go << 'GOEOF'
package structs

import "fmt"

// Person represents a person with basic information
type Person struct {
	FirstName string
	LastName  string
	Age       int
	Email     string
}

// CreatePerson constructs a new Person with the given details
func CreatePerson(firstName string, lastName string, age int, email string) Person {
	return Person{
		FirstName: firstName,
		LastName:  lastName,
		Age:       age,
		Email:     email,
	}
}

// DemonstrateBasicStruct shows how to create and use structs
func DemonstrateBasicStruct() {
	// Create a struct using field names
	person := Person{
		FirstName: "Alice",
		LastName:  "Johnson",
		Age:       28,
		Email:     "alice@example.com",
	}
	fmt.Println("Person:", person)

	// Access individual fields using dot notation
	fmt.Println("Name:", person.FirstName, person.LastName)
	fmt.Println("Age:", person.Age)
	fmt.Println("Email:", person.Email)

	// Modify struct fields directly
	person.Age = 29
	fmt.Println("Updated age:", person.Age)
}
GOEOF
commit_with_date "$DAY2" "Add basic struct definition and creation"

# Commit 2: Struct methods
cat > structs/methods.go << 'GOEOF'
package structs

import "fmt"

// Rectangle represents a geometric rectangle
type Rectangle struct {
	Width  float64
	Height float64
}

// Area calculates the area of the rectangle using a value receiver
func (rectangle Rectangle) Area() float64 {
	return rectangle.Width * rectangle.Height
}

// Perimeter calculates the perimeter of the rectangle
func (rectangle Rectangle) Perimeter() float64 {
	return 2 * (rectangle.Width + rectangle.Height)
}

// Scale multiplies both dimensions by a factor using a pointer receiver
// Pointer receiver is needed to modify the original struct
func (rectangle *Rectangle) Scale(factor float64) {
	rectangle.Width *= factor
	rectangle.Height *= factor
}

// DemonstrateMethods shows value receivers vs pointer receivers
func DemonstrateMethods() {
	rect := Rectangle{Width: 10, Height: 5}

	fmt.Println("Rectangle:", rect)
	fmt.Println("Area:", rect.Area())
	fmt.Println("Perimeter:", rect.Perimeter())

	// Scale modifies the original rectangle because it uses a pointer receiver
	rect.Scale(2)
	fmt.Println("After scaling by 2:", rect)
	fmt.Println("New area:", rect.Area())
}
GOEOF
commit_with_date "$DAY2" "Add struct methods with value and pointer receivers"

# Commit 3: Struct embedding
cat > structs/embedding.go << 'GOEOF'
package structs

import "fmt"

// Address holds location information
type Address struct {
	Street string
	City   string
	State  string
	Zip    string
}

// FormatAddress returns a formatted string of the address
func (address Address) FormatAddress() string {
	return fmt.Sprintf("%s, %s, %s %s", address.Street, address.City, address.State, address.Zip)
}

// Employee represents a worker with personal info and address
// Uses struct embedding to compose types
type Employee struct {
	Person  // Embedded struct — promotes Person's fields
	Address // Embedded struct — promotes Address's fields
	Title   string
	Salary  float64
}

// DemonstrateEmbedding shows how struct embedding promotes fields and methods
func DemonstrateEmbedding() {
	employee := Employee{
		Person: Person{
			FirstName: "Bob",
			LastName:  "Smith",
			Age:       35,
			Email:     "bob@company.com",
		},
		Address: Address{
			Street: "123 Main St",
			City:   "Portland",
			State:  "OR",
			Zip:    "97201",
		},
		Title:  "Software Engineer",
		Salary: 120000,
	}

	// Access promoted fields directly — no need for employee.Person.FirstName
	fmt.Println("Name:", employee.FirstName, employee.LastName)
	fmt.Println("Title:", employee.Title)
	fmt.Println("Address:", employee.FormatAddress())
}
GOEOF
commit_with_date "$DAY2" "Add struct embedding for type composition"

# Commit 4: Struct tags
cat > structs/tags.go << 'GOEOF'
package structs

import (
	"encoding/json"
	"fmt"
)

// APIResponse represents a JSON API response with struct tags
type APIResponse struct {
	StatusCode int    `json:"status_code"`
	Message    string `json:"message"`
	Data       string `json:"data,omitempty"` // omitempty skips empty values in JSON
	Internal   string `json:"-"`              // "-" excludes field from JSON output
}

// DemonstrateStructTags shows how struct tags control JSON serialization
func DemonstrateStructTags() {
	response := APIResponse{
		StatusCode: 200,
		Message:    "Success",
		Data:       "Hello, World!",
		Internal:   "secret-internal-value",
	}

	// Marshal struct to JSON — tags control field names in output
	jsonBytes, marshalError := json.MarshalIndent(response, "", "  ")
	if marshalError != nil {
		fmt.Println("Marshal error:", marshalError)
		return
	}
	fmt.Println("JSON output:")
	fmt.Println(string(jsonBytes))

	// Unmarshal JSON back to struct
	jsonInput := `{"status_code": 404, "message": "Not Found"}`
	var parsedResponse APIResponse
	unmarshalError := json.Unmarshal([]byte(jsonInput), &parsedResponse)
	if unmarshalError != nil {
		fmt.Println("Unmarshal error:", unmarshalError)
		return
	}
	fmt.Println("Parsed response:", parsedResponse)
}
GOEOF
commit_with_date "$DAY2" "Add struct tags for JSON serialization"

# Commit 5: Constructor pattern
cat > structs/constructor.go << 'GOEOF'
package structs

import (
	"errors"
	"fmt"
)

// BankAccount represents a simple bank account
type BankAccount struct {
	accountHolder string
	balance       float64
	isActive      bool
}

// NewBankAccount creates a validated BankAccount — Go's constructor pattern
func NewBankAccount(holder string, initialDeposit float64) (*BankAccount, error) {
	if holder == "" {
		return nil, errors.New("account holder name is required")
	}
	if initialDeposit < 0 {
		return nil, errors.New("initial deposit cannot be negative")
	}

	return &BankAccount{
		accountHolder: holder,
		balance:       initialDeposit,
		isActive:      true,
	}, nil
}

// Deposit adds funds to the account
func (account *BankAccount) Deposit(amount float64) error {
	if amount <= 0 {
		return errors.New("deposit amount must be positive")
	}
	account.balance += amount
	return nil
}

// GetBalance returns the current balance
func (account *BankAccount) GetBalance() float64 {
	return account.balance
}

// GetHolder returns the account holder name
func (account *BankAccount) GetHolder() string {
	return account.accountHolder
}

// DemonstrateConstructor shows the constructor pattern with validation
func DemonstrateConstructor() {
	account, creationError := NewBankAccount("Alice", 1000)
	if creationError != nil {
		fmt.Println("Error:", creationError)
		return
	}

	fmt.Println("Account holder:", account.GetHolder())
	fmt.Println("Balance:", account.GetBalance())

	depositError := account.Deposit(500)
	if depositError != nil {
		fmt.Println("Deposit error:", depositError)
		return
	}
	fmt.Println("After deposit:", account.GetBalance())

	// Try creating an invalid account
	_, invalidError := NewBankAccount("", 100)
	fmt.Println("Invalid account error:", invalidError)
}
GOEOF
commit_with_date "$DAY2" "Add constructor pattern with validation"

# Commit 6: Comparable structs
cat > structs/comparable.go << 'GOEOF'
package structs

import "fmt"

// Point represents a 2D coordinate
type Point struct {
	X int
	Y int
}

// DemonstrateComparable shows struct comparison and usage as map keys
func DemonstrateComparable() {
	// Structs with comparable fields can be compared with ==
	pointA := Point{X: 1, Y: 2}
	pointB := Point{X: 1, Y: 2}
	pointC := Point{X: 3, Y: 4}

	fmt.Println("A == B:", pointA == pointB) // true
	fmt.Println("A == C:", pointA == pointC) // false

	// Comparable structs can be used as map keys
	pointLabels := map[Point]string{
		{X: 0, Y: 0}: "origin",
		{X: 1, Y: 0}: "unit-x",
		{X: 0, Y: 1}: "unit-y",
	}

	targetPoint := Point{X: 0, Y: 0}
	label := pointLabels[targetPoint]
	fmt.Println("Label for origin:", label)
}
GOEOF
commit_with_date "$DAY2" "Add comparable structs and map key usage"

# ============================================================
# DAY 3: Oct 7, 2025 — Interfaces
# ============================================================
DAY3="2025-10-07"

# Commit 1: Basic interface
mkdir -p interfaces
cat > interfaces/shape.go << 'GOEOF'
package interfaces

import (
	"fmt"
	"math"
)

// Shape defines the behavior any geometric shape must implement
type Shape interface {
	Area() float64
	Perimeter() float64
}

// Circle implements the Shape interface
type Circle struct {
	Radius float64
}

// Area calculates the area of the circle
func (circle Circle) Area() float64 {
	return math.Pi * circle.Radius * circle.Radius
}

// Perimeter calculates the circumference of the circle
func (circle Circle) Perimeter() float64 {
	return 2 * math.Pi * circle.Radius
}

// Triangle implements the Shape interface
type Triangle struct {
	SideA float64
	SideB float64
	SideC float64
}

// Area calculates the area using Heron's formula
func (triangle Triangle) Area() float64 {
	semiPerimeter := triangle.Perimeter() / 2
	return math.Sqrt(
		semiPerimeter *
			(semiPerimeter - triangle.SideA) *
			(semiPerimeter - triangle.SideB) *
			(semiPerimeter - triangle.SideC),
	)
}

// Perimeter calculates the sum of all three sides
func (triangle Triangle) Perimeter() float64 {
	return triangle.SideA + triangle.SideB + triangle.SideC
}

// PrintShapeInfo prints area and perimeter for any Shape implementation
func PrintShapeInfo(shape Shape) {
	fmt.Printf("Area: %.2f\n", shape.Area())
	fmt.Printf("Perimeter: %.2f\n", shape.Perimeter())
}

// DemonstrateShapes shows implicit interface satisfaction in Go
func DemonstrateShapes() {
	circle := Circle{Radius: 5}
	triangle := Triangle{SideA: 3, SideB: 4, SideC: 5}

	fmt.Println("Circle:")
	PrintShapeInfo(circle)

	fmt.Println("Triangle:")
	PrintShapeInfo(triangle)
}
GOEOF
commit_with_date "$DAY3" "Add Shape interface with Circle and Triangle implementations"

# Commit 2: Interface composition
cat > interfaces/composition.go << 'GOEOF'
package interfaces

import "fmt"

// Reader defines read behavior
type Reader interface {
	Read(data []byte) (int, error)
}

// Writer defines write behavior
type Writer interface {
	Write(data []byte) (int, error)
}

// ReadWriter composes Reader and Writer into a single interface
type ReadWriter interface {
	Reader
	Writer
}

// Buffer implements ReadWriter by satisfying both Reader and Writer
type Buffer struct {
	content []byte
}

// Read copies data from the buffer into the provided byte slice
func (buffer *Buffer) Read(data []byte) (int, error) {
	bytesCopied := copy(data, buffer.content)
	return bytesCopied, nil
}

// Write appends data to the buffer
func (buffer *Buffer) Write(data []byte) (int, error) {
	buffer.content = append(buffer.content, data...)
	return len(data), nil
}

// DemonstrateComposition shows how interface composition works
func DemonstrateComposition() {
	buffer := &Buffer{}

	// Buffer satisfies ReadWriter because it implements both Read and Write
	var readWriter ReadWriter = buffer

	bytesWritten, _ := readWriter.Write([]byte("Hello, interfaces!"))
	fmt.Println("Bytes written:", bytesWritten)

	readBuffer := make([]byte, 100)
	bytesRead, _ := readWriter.Read(readBuffer)
	fmt.Println("Bytes read:", bytesRead)
	fmt.Println("Content:", string(readBuffer[:bytesRead]))
}
GOEOF
commit_with_date "$DAY3" "Add interface composition with Reader and Writer"

# Commit 3: Empty interface and type assertions
cat > interfaces/assertions.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY3" "Add type assertions and type switch examples"

# Commit 4: Stringer interface
cat > interfaces/stringer.go << 'GOEOF'
package interfaces

import "fmt"

// Color represents an RGB color that implements fmt.Stringer
type Color struct {
	Red   uint8
	Green uint8
	Blue  uint8
	Name  string
}

// String implements the fmt.Stringer interface for custom print formatting
func (color Color) String() string {
	return fmt.Sprintf("%s (#%02x%02x%02x)", color.Name, color.Red, color.Green, color.Blue)
}

// DemonstrateStringer shows how implementing fmt.Stringer customizes print output
func DemonstrateStringer() {
	colors := []Color{
		{Red: 255, Green: 0, Blue: 0, Name: "Red"},
		{Red: 0, Green: 255, Blue: 0, Name: "Green"},
		{Red: 0, Green: 0, Blue: 255, Name: "Blue"},
		{Red: 255, Green: 165, Blue: 0, Name: "Orange"},
	}

	// fmt.Println automatically calls String() method
	for _, color := range colors {
		fmt.Println(color)
	}
}
GOEOF
commit_with_date "$DAY3" "Add Stringer interface implementation"

# Commit 5: Interface satisfaction check
cat > interfaces/satisfaction.go << 'GOEOF'
package interfaces

import "fmt"

// Notifier defines something that can send notifications
type Notifier interface {
	Notify(message string) error
}

// EmailNotifier sends notifications via email
type EmailNotifier struct {
	Address string
}

// Notify sends an email notification
func (notifier *EmailNotifier) Notify(message string) error {
	fmt.Printf("Sending email to %s: %s\n", notifier.Address, message)
	return nil
}

// SMSNotifier sends notifications via SMS
type SMSNotifier struct {
	PhoneNumber string
}

// Notify sends an SMS notification
func (notifier *SMSNotifier) Notify(message string) error {
	fmt.Printf("Sending SMS to %s: %s\n", notifier.PhoneNumber, message)
	return nil
}

// Compile-time interface satisfaction checks
// These lines verify types implement Notifier at compile time, not runtime
var _ Notifier = (*EmailNotifier)(nil)
var _ Notifier = (*SMSNotifier)(nil)

// SendAlert sends a notification through any Notifier implementation
func SendAlert(notifier Notifier, message string) {
	notificationError := notifier.Notify(message)
	if notificationError != nil {
		fmt.Println("Notification failed:", notificationError)
	}
}

// DemonstrateSatisfaction shows polymorphism through interfaces
func DemonstrateSatisfaction() {
	emailNotifier := &EmailNotifier{Address: "user@example.com"}
	smsNotifier := &SMSNotifier{PhoneNumber: "+1234567890"}

	// Both types satisfy Notifier, so both can be passed to SendAlert
	SendAlert(emailNotifier, "Server is down!")
	SendAlert(smsNotifier, "Server is down!")
}
GOEOF
commit_with_date "$DAY3" "Add compile-time interface satisfaction checks"

# ============================================================
# DAY 4: Oct 8, 2025 — Error Handling
# ============================================================
DAY4="2025-10-08"

# Commit 1: Basic error handling
mkdir -p errorhandling
cat > errorhandling/basic.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY4" "Add basic error handling with errors.New and fmt.Errorf"

# Commit 2: Custom errors
cat > errorhandling/custom.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY4" "Add custom error types with ValidationError and NotFoundError"

# Commit 3: Error wrapping
cat > errorhandling/wrapping.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY4" "Add error wrapping with errors.Is and errors.As"

# Commit 4: Panic and recover
cat > errorhandling/panic.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY4" "Add panic and recover patterns"

# Commit 5: Error handling best practices
cat > errorhandling/bestpractices.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY4" "Add error handling best practices with Unwrap pattern"

# ============================================================
# DAY 5: Oct 9, 2025 — Goroutines and Channels
# ============================================================
DAY5="2025-10-09"

# Commit 1: Basic goroutines
mkdir -p concurrency
cat > concurrency/goroutines.go << 'GOEOF'
package concurrency

import (
	"fmt"
	"sync"
	"time"
)

// PrintNumbers prints numbers with a delay to simulate work
func PrintNumbers(label string, count int, waitGroup *sync.WaitGroup) {
	defer waitGroup.Done() // Signal completion when function returns

	for i := 1; i <= count; i++ {
		fmt.Printf("[%s] %d\n", label, i)
		time.Sleep(100 * time.Millisecond)
	}
}

// DemonstrateGoroutines shows how goroutines run concurrently
func DemonstrateGoroutines() {
	var waitGroup sync.WaitGroup

	// Launch three goroutines that run concurrently
	waitGroup.Add(3)
	go PrintNumbers("goroutine-A", 5, &waitGroup)
	go PrintNumbers("goroutine-B", 5, &waitGroup)
	go PrintNumbers("goroutine-C", 5, &waitGroup)

	// Wait for all goroutines to finish before returning
	waitGroup.Wait()
	fmt.Println("All goroutines completed")
}
GOEOF
commit_with_date "$DAY5" "Add basic goroutines with WaitGroup synchronization"

# Commit 2: Channels
cat > concurrency/channels.go << 'GOEOF'
package concurrency

import "fmt"

// DemonstrateChannels shows basic channel communication between goroutines
func DemonstrateChannels() {
	// Create an unbuffered channel — sender blocks until receiver is ready
	messageChannel := make(chan string)

	// Send a message from a goroutine
	go func() {
		messageChannel <- "Hello from goroutine!"
	}()

	// Receive the message in the main goroutine
	receivedMessage := <-messageChannel
	fmt.Println("Received:", receivedMessage)
}

// DemonstrateBufferedChannels shows channels with a fixed capacity
func DemonstrateBufferedChannels() {
	// Buffered channel can hold up to 3 values before blocking
	numberChannel := make(chan int, 3)

	// Send values without blocking because buffer has capacity
	numberChannel <- 10
	numberChannel <- 20
	numberChannel <- 30

	// Receive all buffered values
	fmt.Println("First:", <-numberChannel)
	fmt.Println("Second:", <-numberChannel)
	fmt.Println("Third:", <-numberChannel)
}

// SumWorker calculates the sum of a slice and sends the result on a channel
func SumWorker(numbers []int, resultChannel chan int) {
	total := 0
	for _, number := range numbers {
		total += number
	}
	resultChannel <- total
}

// DemonstrateChannelCoordination shows using channels to collect results
func DemonstrateChannelCoordination() {
	numbers := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}

	resultChannel := make(chan int, 2)

	// Split work between two goroutines
	midpoint := len(numbers) / 2
	go SumWorker(numbers[:midpoint], resultChannel)
	go SumWorker(numbers[midpoint:], resultChannel)

	// Collect results from both workers
	firstHalfSum := <-resultChannel
	secondHalfSum := <-resultChannel
	totalSum := firstHalfSum + secondHalfSum

	fmt.Println("Total sum:", totalSum)
}
GOEOF
commit_with_date "$DAY5" "Add channels — unbuffered, buffered, and coordination"

# Commit 3: Select statement
cat > concurrency/select.go << 'GOEOF'
package concurrency

import (
	"fmt"
	"time"
)

// DemonstrateSelect shows the select statement for multiplexing channels
func DemonstrateSelect() {
	fastChannel := make(chan string)
	slowChannel := make(chan string)

	// Fast responder — completes in 100ms
	go func() {
		time.Sleep(100 * time.Millisecond)
		fastChannel <- "fast response"
	}()

	// Slow responder — completes in 500ms
	go func() {
		time.Sleep(500 * time.Millisecond)
		slowChannel <- "slow response"
	}()

	// Select receives from whichever channel is ready first
	for i := 0; i < 2; i++ {
		select {
		case fastMessage := <-fastChannel:
			fmt.Println("Received:", fastMessage)
		case slowMessage := <-slowChannel:
			fmt.Println("Received:", slowMessage)
		}
	}
}

// DemonstrateTimeout shows how to use select with a timeout
func DemonstrateTimeout() {
	resultChannel := make(chan string)

	// Simulate slow work that takes 2 seconds
	go func() {
		time.Sleep(2 * time.Second)
		resultChannel <- "completed"
	}()

	// Wait for result but timeout after 500ms
	select {
	case result := <-resultChannel:
		fmt.Println("Got result:", result)
	case <-time.After(500 * time.Millisecond):
		fmt.Println("Timed out waiting for result")
	}
}
GOEOF
commit_with_date "$DAY5" "Add select statement with timeout pattern"

# Commit 4: Channel directions
cat > concurrency/directions.go << 'GOEOF'
package concurrency

import "fmt"

// Producer sends values to a send-only channel
func Producer(outputChannel chan<- int, count int) {
	for i := 0; i < count; i++ {
		outputChannel <- i * i // Send squares
	}
	close(outputChannel)
}

// Consumer reads values from a receive-only channel
func Consumer(inputChannel <-chan int) []int {
	var collectedValues []int
	// Range over channel until it's closed
	for value := range inputChannel {
		collectedValues = append(collectedValues, value)
	}
	return collectedValues
}

// DemonstrateDirections shows directional channels for type safety
func DemonstrateDirections() {
	// Bidirectional channel passed to functions with restricted directions
	dataChannel := make(chan int)

	go Producer(dataChannel, 5)
	results := Consumer(dataChannel)

	fmt.Println("Received squares:", results)
}
GOEOF
commit_with_date "$DAY5" "Add directional channels for producer-consumer pattern"

# Commit 5: Done channel pattern
cat > concurrency/done.go << 'GOEOF'
package concurrency

import (
	"fmt"
	"time"
)

// Worker simulates a long-running task that can be cancelled via done channel
func Worker(workerID int, doneChannel <-chan struct{}) {
	ticker := time.NewTicker(200 * time.Millisecond)
	defer ticker.Stop()

	for {
		select {
		case <-doneChannel:
			fmt.Printf("Worker %d: received shutdown signal\n", workerID)
			return
		case <-ticker.C:
			fmt.Printf("Worker %d: doing work...\n", workerID)
		}
	}
}

// DemonstrateDoneChannel shows the done channel pattern for cancellation
func DemonstrateDoneChannel() {
	doneChannel := make(chan struct{})

	// Start three workers
	for workerID := 1; workerID <= 3; workerID++ {
		go Worker(workerID, doneChannel)
	}

	// Let workers run for 500ms
	time.Sleep(500 * time.Millisecond)

	// Signal all workers to stop by closing the channel
	// Closing a channel unblocks all receivers — broadcasts shutdown
	fmt.Println("Sending shutdown signal...")
	close(doneChannel)

	// Give workers time to clean up
	time.Sleep(100 * time.Millisecond)
	fmt.Println("All workers stopped")
}
GOEOF
commit_with_date "$DAY5" "Add done channel pattern for graceful shutdown"

# ============================================================
# DAY 6: Oct 10, 2025 — Slices and Maps
# ============================================================
DAY6="2025-10-10"

# Commit 1: Slice basics
mkdir -p collections
cat > collections/slices.go << 'GOEOF'
package collections

import "fmt"

// DemonstrateSlices shows slice creation, appending, and slicing operations
func DemonstrateSlices() {
	// Create a slice using a literal
	fruits := []string{"apple", "banana", "cherry"}
	fmt.Println("Fruits:", fruits)
	fmt.Println("Length:", len(fruits), "Capacity:", cap(fruits))

	// Append elements — may allocate new underlying array if capacity exceeded
	fruits = append(fruits, "date", "elderberry")
	fmt.Println("After append:", fruits)
	fmt.Println("Length:", len(fruits), "Capacity:", cap(fruits))

	// Slice a slice — creates a view into the same underlying array
	firstTwo := fruits[:2]
	lastTwo := fruits[len(fruits)-2:]
	fmt.Println("First two:", firstTwo)
	fmt.Println("Last two:", lastTwo)
}

// DemonstrateSliceMake shows creating slices with make
func DemonstrateSliceMake() {
	// make([]T, length, capacity) — preallocate for known sizes
	scores := make([]int, 0, 10)
	fmt.Println("Empty scores — length:", len(scores), "capacity:", cap(scores))

	// Append values to the preallocated slice
	for i := 1; i <= 5; i++ {
		scores = append(scores, i*10)
	}
	fmt.Println("Scores:", scores)
	fmt.Println("Length:", len(scores), "Capacity:", cap(scores))
}
GOEOF
commit_with_date "$DAY6" "Add slice basics — creation, append, and slicing"

# Commit 2: Slice operations
cat > collections/slice_ops.go << 'GOEOF'
package collections

import "fmt"

// FilterSlice returns elements that satisfy the predicate function
func FilterSlice(numbers []int, predicate func(int) bool) []int {
	var filtered []int
	for _, number := range numbers {
		if predicate(number) {
			filtered = append(filtered, number)
		}
	}
	return filtered
}

// MapSlice transforms each element using the transform function
func MapSlice(numbers []int, transform func(int) int) []int {
	mapped := make([]int, len(numbers))
	for index, number := range numbers {
		mapped[index] = transform(number)
	}
	return mapped
}

// ReduceSlice combines all elements into a single value
func ReduceSlice(numbers []int, initial int, accumulator func(int, int) int) int {
	result := initial
	for _, number := range numbers {
		result = accumulator(result, number)
	}
	return result
}

// DemonstrateSliceOperations shows functional-style slice operations
func DemonstrateSliceOperations() {
	numbers := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}

	// Filter even numbers
	isEven := func(n int) bool { return n%2 == 0 }
	evenNumbers := FilterSlice(numbers, isEven)
	fmt.Println("Even numbers:", evenNumbers)

	// Double each number
	double := func(n int) int { return n * 2 }
	doubled := MapSlice(numbers, double)
	fmt.Println("Doubled:", doubled)

	// Sum all numbers
	add := func(a int, b int) int { return a + b }
	total := ReduceSlice(numbers, 0, add)
	fmt.Println("Sum:", total)
}
GOEOF
commit_with_date "$DAY6" "Add Filter, Map, and Reduce operations for slices"

# Commit 3: Copy and delete
cat > collections/slice_modify.go << 'GOEOF'
package collections

import "fmt"

// RemoveAtIndex removes an element from a slice at the given index
func RemoveAtIndex(slice []string, index int) []string {
	// Create a new slice to avoid modifying the original's underlying array
	result := make([]string, 0, len(slice)-1)
	result = append(result, slice[:index]...)
	result = append(result, slice[index+1:]...)
	return result
}

// InsertAtIndex inserts an element into a slice at the given index
func InsertAtIndex(slice []string, index int, value string) []string {
	result := make([]string, 0, len(slice)+1)
	result = append(result, slice[:index]...)
	result = append(result, value)
	result = append(result, slice[index:]...)
	return result
}

// DemonstrateSliceModifications shows copy, remove, and insert operations
func DemonstrateSliceModifications() {
	original := []string{"a", "b", "c", "d", "e"}

	// Copy a slice to create an independent copy
	copied := make([]string, len(original))
	copy(copied, original)

	// Modify copied slice — original is unaffected
	copied[0] = "z"
	fmt.Println("Original:", original)
	fmt.Println("Copied:", copied)

	// Remove element at index 2
	afterRemove := RemoveAtIndex(original, 2)
	fmt.Println("After removing index 2:", afterRemove)

	// Insert element at index 1
	afterInsert := InsertAtIndex(original, 1, "X")
	fmt.Println("After inserting X at index 1:", afterInsert)
}
GOEOF
commit_with_date "$DAY6" "Add slice copy, remove, and insert operations"

# Commit 4: Map basics
cat > collections/maps.go << 'GOEOF'
package collections

import "fmt"

// DemonstrateMaps shows map creation, access, and iteration
func DemonstrateMaps() {
	// Create a map using a literal
	capitalCities := map[string]string{
		"France":  "Paris",
		"Japan":   "Tokyo",
		"Brazil":  "Brasilia",
		"Germany": "Berlin",
	}
	fmt.Println("Capitals:", capitalCities)

	// Access a value by key
	japanCapital := capitalCities["Japan"]
	fmt.Println("Japan capital:", japanCapital)

	// Check if a key exists using comma-ok pattern
	capital, exists := capitalCities["Spain"]
	if !exists {
		fmt.Println("Spain not found in map")
	} else {
		fmt.Println("Spain capital:", capital)
	}

	// Add a new entry
	capitalCities["Spain"] = "Madrid"
	fmt.Println("After adding Spain:", capitalCities)

	// Delete an entry
	delete(capitalCities, "Brazil")
	fmt.Println("After removing Brazil:", capitalCities)

	// Iterate over map entries — order is randomized by Go runtime
	fmt.Println("All capitals:")
	for country, city := range capitalCities {
		fmt.Printf("  %s: %s\n", country, city)
	}
}
GOEOF
commit_with_date "$DAY6" "Add map basics — creation, access, delete, iteration"

# Commit 5: Map operations
cat > collections/map_ops.go << 'GOEOF'
package collections

import (
	"fmt"
	"strings"
)

// WordFrequency counts the occurrence of each word in a text
func WordFrequency(text string) map[string]int {
	frequencyMap := make(map[string]int)
	words := strings.Fields(strings.ToLower(text))

	for _, word := range words {
		frequencyMap[word]++
	}
	return frequencyMap
}

// InvertMap swaps keys and values in a map
func InvertMap(original map[string]int) map[int][]string {
	inverted := make(map[int][]string)
	for key, value := range original {
		inverted[value] = append(inverted[value], key)
	}
	return inverted
}

// MergeMaps combines two maps — second map values override first on conflict
func MergeMaps(first map[string]int, second map[string]int) map[string]int {
	merged := make(map[string]int, len(first)+len(second))
	for key, value := range first {
		merged[key] = value
	}
	for key, value := range second {
		merged[key] = value
	}
	return merged
}

// DemonstrateMapOperations shows practical map patterns
func DemonstrateMapOperations() {
	// Word frequency counter
	sampleText := "the quick brown fox jumps over the lazy dog the fox"
	frequencies := WordFrequency(sampleText)
	fmt.Println("Word frequencies:", frequencies)

	// Invert map — group keys by their values
	inverted := InvertMap(frequencies)
	fmt.Println("Inverted (grouped by count):", inverted)

	// Merge maps
	mapA := map[string]int{"a": 1, "b": 2}
	mapB := map[string]int{"b": 3, "c": 4}
	merged := MergeMaps(mapA, mapB)
	fmt.Println("Merged:", merged)
}
GOEOF
commit_with_date "$DAY6" "Add map operations — word frequency, invert, merge"

# Commit 6: Sets using maps
cat > collections/sets.go << 'GOEOF'
package collections

import "fmt"

// StringSet implements a set using a map with empty struct values
type StringSet struct {
	elements map[string]struct{}
}

// NewStringSet creates an empty StringSet
func NewStringSet() *StringSet {
	return &StringSet{
		elements: make(map[string]struct{}),
	}
}

// Add inserts a value into the set
func (set *StringSet) Add(value string) {
	set.elements[value] = struct{}{}
}

// Contains checks if a value exists in the set
func (set *StringSet) Contains(value string) bool {
	_, exists := set.elements[value]
	return exists
}

// Remove deletes a value from the set
func (set *StringSet) Remove(value string) {
	delete(set.elements, value)
}

// Size returns the number of elements in the set
func (set *StringSet) Size() int {
	return len(set.elements)
}

// Values returns all elements as a slice
func (set *StringSet) Values() []string {
	values := make([]string, 0, len(set.elements))
	for key := range set.elements {
		values = append(values, key)
	}
	return values
}

// DemonstrateSets shows set implementation using maps
func DemonstrateSets() {
	uniqueTags := NewStringSet()

	// Add elements — duplicates are automatically ignored
	uniqueTags.Add("go")
	uniqueTags.Add("programming")
	uniqueTags.Add("go") // duplicate ignored
	uniqueTags.Add("concurrency")

	fmt.Println("Set size:", uniqueTags.Size())
	fmt.Println("Contains 'go':", uniqueTags.Contains("go"))
	fmt.Println("Contains 'rust':", uniqueTags.Contains("rust"))
	fmt.Println("All values:", uniqueTags.Values())

	uniqueTags.Remove("programming")
	fmt.Println("After remove:", uniqueTags.Values())
}
GOEOF
commit_with_date "$DAY6" "Add set implementation using maps with empty struct"

# ============================================================
# DAY 7: Oct 11, 2025 — Pointers and Functions
# ============================================================
DAY7="2025-10-11"

# Commit 1: Pointer basics
mkdir -p pointers
cat > pointers/basics.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY7" "Add pointer basics — declaration, dereferencing, swap"

# Commit 2: Pointer to struct
cat > pointers/structs.go << 'GOEOF'
package pointers

import "fmt"

// Config holds application configuration
type Config struct {
	Host     string
	Port     int
	LogLevel string
}

// NewConfig creates a Config and returns a pointer to it
func NewConfig(host string, port int) *Config {
	return &Config{
		Host:     host,
		Port:     port,
		LogLevel: "info",
	}
}

// SetLogLevel updates the log level on the config
func (config *Config) SetLogLevel(level string) {
	config.LogLevel = level
}

// DemonstrateStructPointers shows pointers with structs
func DemonstrateStructPointers() {
	// new() allocates zeroed memory and returns a pointer
	configFromNew := new(Config)
	fmt.Println("Zero config:", configFromNew)

	// Constructor function returning a pointer
	config := NewConfig("localhost", 8080)
	fmt.Println("Config:", config)

	// Go automatically dereferences struct pointers for field access
	// config.Host is shorthand for (*config).Host
	fmt.Println("Host:", config.Host)
	fmt.Println("Port:", config.Port)

	config.SetLogLevel("debug")
	fmt.Println("Log level:", config.LogLevel)
}
GOEOF
commit_with_date "$DAY7" "Add pointer to struct with constructor pattern"

# Commit 3: Functions as values
mkdir -p functions
cat > functions/values.go << 'GOEOF'
package functions

import (
	"fmt"
	"strings"
)

// Transformer is a function type that transforms a string
type Transformer func(string) string

// ApplyTransformer applies a transformation function to an input string
func ApplyTransformer(input string, transform Transformer) string {
	return transform(input)
}

// ChainTransformers combines multiple transformers into one
func ChainTransformers(transformers ...Transformer) Transformer {
	return func(input string) string {
		result := input
		for _, transform := range transformers {
			result = transform(result)
		}
		return result
	}
}

// DemonstrateFunctionValues shows functions as first-class values
func DemonstrateFunctionValues() {
	// Assign functions to variables
	shout := Transformer(strings.ToUpper)
	whisper := Transformer(strings.ToLower)

	fmt.Println(ApplyTransformer("Hello World", shout))
	fmt.Println(ApplyTransformer("Hello World", whisper))

	// Chain multiple transformers together
	trimAndUpper := ChainTransformers(
		strings.TrimSpace,
		strings.ToUpper,
	)

	result := trimAndUpper("  hello, go!  ")
	fmt.Println("Chained result:", result)
}
GOEOF
commit_with_date "$DAY7" "Add functions as first-class values with chaining"

# Commit 4: Closures
cat > functions/closures.go << 'GOEOF'
package functions

import "fmt"

// Counter returns a closure that increments and returns a count
func Counter(start int) func() int {
	currentCount := start
	return func() int {
		currentCount++
		return currentCount
	}
}

// Multiplier returns a closure that multiplies input by a fixed factor
func Multiplier(factor int) func(int) int {
	return func(value int) int {
		return value * factor
	}
}

// DemonstrateClosures shows how closures capture and retain state
func DemonstrateClosures() {
	// Each counter has its own independent state
	counterA := Counter(0)
	counterB := Counter(10)

	fmt.Println("Counter A:", counterA()) // 1
	fmt.Println("Counter A:", counterA()) // 2
	fmt.Println("Counter B:", counterB()) // 11
	fmt.Println("Counter A:", counterA()) // 3
	fmt.Println("Counter B:", counterB()) // 12

	// Multiplier closure captures the factor
	double := Multiplier(2)
	triple := Multiplier(3)

	fmt.Println("Double 5:", double(5))  // 10
	fmt.Println("Triple 5:", triple(5))  // 15
}
GOEOF
commit_with_date "$DAY7" "Add closures — counter and multiplier patterns"

# Commit 5: Variadic functions
cat > functions/variadic.go << 'GOEOF'
package functions

import (
	"fmt"
	"strings"
)

// Sum accepts any number of integers and returns their sum
func Sum(numbers ...int) int {
	total := 0
	for _, number := range numbers {
		total += number
	}
	return total
}

// JoinWithSeparator joins strings with a custom separator
func JoinWithSeparator(separator string, parts ...string) string {
	return strings.Join(parts, separator)
}

// Max returns the largest number from a variadic list
func Max(first int, rest ...int) int {
	largest := first
	for _, number := range rest {
		if number > largest {
			largest = number
		}
	}
	return largest
}

// DemonstrateVariadic shows variadic function usage
func DemonstrateVariadic() {
	fmt.Println("Sum:", Sum(1, 2, 3, 4, 5))
	fmt.Println("Sum:", Sum(10, 20))

	fmt.Println("Joined:", JoinWithSeparator(", ", "Go", "is", "great"))
	fmt.Println("Joined:", JoinWithSeparator("-", "2025", "10", "11"))

	fmt.Println("Max:", Max(3, 7, 2, 9, 1))

	// Spread a slice into variadic parameters using ...
	numbers := []int{100, 200, 300}
	fmt.Println("Sum of slice:", Sum(numbers...))
}
GOEOF
commit_with_date "$DAY7" "Add variadic functions — Sum, Join, Max"

# Commit 6: Defer
cat > functions/defer.go << 'GOEOF'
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
GOEOF
commit_with_date "$DAY7" "Add defer for cleanup and resource management"

# Commit 7: Update README with final summary
cat > README.md << 'GOEOF'
# Go Fundamentals

A collection of Go fundamentals covering core language features and patterns.

## Topics Covered

### Variables and Types
- Variable declarations (var, :=, grouped)
- Basic types and zero values
- Type conversions with strconv
- Iota-based enum patterns
- Multiple assignment

### Structs and Methods
- Struct definition and creation
- Value receivers vs pointer receivers
- Struct embedding for composition
- Struct tags for JSON serialization
- Constructor pattern with validation
- Comparable structs as map keys

### Interfaces
- Implicit interface satisfaction
- Interface composition (Reader + Writer = ReadWriter)
- Type assertions and type switches
- fmt.Stringer implementation
- Compile-time satisfaction checks

### Error Handling
- errors.New and fmt.Errorf
- Custom error types
- Error wrapping with %w
- errors.Is and errors.As
- Panic and recover
- Unwrap pattern for error chains

### Goroutines and Channels
- Goroutines with WaitGroup
- Unbuffered and buffered channels
- Select statement with timeout
- Directional channels
- Done channel for graceful shutdown

### Slices and Maps
- Slice creation, append, and slicing
- Filter, Map, Reduce operations
- Slice copy, remove, and insert
- Map creation, access, and iteration
- Word frequency, invert, merge
- Set implementation with empty struct

### Pointers and Functions
- Pointer declaration and dereferencing
- Pointer receivers for structs
- Functions as first-class values
- Closures with captured state
- Variadic functions
- Defer for cleanup
GOEOF
commit_with_date "$DAY7" "Update README with complete topic summary"

echo ""
echo "=== Done! ==="
git log --oneline --all
