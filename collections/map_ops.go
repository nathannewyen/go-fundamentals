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
