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
