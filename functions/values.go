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
