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
