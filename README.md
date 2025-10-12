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
