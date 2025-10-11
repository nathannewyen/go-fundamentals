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
