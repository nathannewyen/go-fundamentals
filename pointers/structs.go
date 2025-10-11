package pointers

import "fmt"

// Config holds application configuration
type Config struct {
	Host     string
	Port     int
	LogLevel string
}

// NewConfig creates a Config and returns a pointer to it
func NewConfig(host string, port int) *Config {
	return &Config{
		Host:     host,
		Port:     port,
		LogLevel: "info",
	}
}

// SetLogLevel updates the log level on the config
func (config *Config) SetLogLevel(level string) {
	config.LogLevel = level
}

// DemonstrateStructPointers shows pointers with structs
func DemonstrateStructPointers() {
	// new() allocates zeroed memory and returns a pointer
	configFromNew := new(Config)
	fmt.Println("Zero config:", configFromNew)

	// Constructor function returning a pointer
	config := NewConfig("localhost", 8080)
	fmt.Println("Config:", config)

	// Go automatically dereferences struct pointers for field access
	// config.Host is shorthand for (*config).Host
	fmt.Println("Host:", config.Host)
	fmt.Println("Port:", config.Port)

	config.SetLogLevel("debug")
	fmt.Println("Log level:", config.LogLevel)
}
