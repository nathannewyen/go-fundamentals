package structs

import (
	"encoding/json"
	"fmt"
)

// APIResponse represents a JSON API response with struct tags
type APIResponse struct {
	StatusCode int    `json:"status_code"`
	Message    string `json:"message"`
	Data       string `json:"data,omitempty"` // omitempty skips empty values in JSON
	Internal   string `json:"-"`              // "-" excludes field from JSON output
}

// DemonstrateStructTags shows how struct tags control JSON serialization
func DemonstrateStructTags() {
	response := APIResponse{
		StatusCode: 200,
		Message:    "Success",
		Data:       "Hello, World!",
		Internal:   "secret-internal-value",
	}

	// Marshal struct to JSON — tags control field names in output
	jsonBytes, marshalError := json.MarshalIndent(response, "", "  ")
	if marshalError != nil {
		fmt.Println("Marshal error:", marshalError)
		return
	}
	fmt.Println("JSON output:")
	fmt.Println(string(jsonBytes))

	// Unmarshal JSON back to struct
	jsonInput := `{"status_code": 404, "message": "Not Found"}`
	var parsedResponse APIResponse
	unmarshalError := json.Unmarshal([]byte(jsonInput), &parsedResponse)
	if unmarshalError != nil {
		fmt.Println("Unmarshal error:", unmarshalError)
		return
	}
	fmt.Println("Parsed response:", parsedResponse)
}
