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
