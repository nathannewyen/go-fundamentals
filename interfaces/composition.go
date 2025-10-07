package interfaces

import "fmt"

// Reader defines read behavior
type Reader interface {
	Read(data []byte) (int, error)
}

// Writer defines write behavior
type Writer interface {
	Write(data []byte) (int, error)
}

// ReadWriter composes Reader and Writer into a single interface
type ReadWriter interface {
	Reader
	Writer
}

// Buffer implements ReadWriter by satisfying both Reader and Writer
type Buffer struct {
	content []byte
}

// Read copies data from the buffer into the provided byte slice
func (buffer *Buffer) Read(data []byte) (int, error) {
	bytesCopied := copy(data, buffer.content)
	return bytesCopied, nil
}

// Write appends data to the buffer
func (buffer *Buffer) Write(data []byte) (int, error) {
	buffer.content = append(buffer.content, data...)
	return len(data), nil
}

// DemonstrateComposition shows how interface composition works
func DemonstrateComposition() {
	buffer := &Buffer{}

	// Buffer satisfies ReadWriter because it implements both Read and Write
	var readWriter ReadWriter = buffer

	bytesWritten, _ := readWriter.Write([]byte("Hello, interfaces!"))
	fmt.Println("Bytes written:", bytesWritten)

	readBuffer := make([]byte, 100)
	bytesRead, _ := readWriter.Read(readBuffer)
	fmt.Println("Bytes read:", bytesRead)
	fmt.Println("Content:", string(readBuffer[:bytesRead]))
}
