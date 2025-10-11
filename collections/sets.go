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
