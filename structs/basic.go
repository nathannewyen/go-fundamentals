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
