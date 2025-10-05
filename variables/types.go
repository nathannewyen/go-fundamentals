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
