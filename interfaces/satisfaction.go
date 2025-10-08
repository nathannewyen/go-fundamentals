package interfaces

import "fmt"

// Notifier defines something that can send notifications
type Notifier interface {
	Notify(message string) error
}

// EmailNotifier sends notifications via email
type EmailNotifier struct {
	Address string
}

// Notify sends an email notification
func (notifier *EmailNotifier) Notify(message string) error {
	fmt.Printf("Sending email to %s: %s\n", notifier.Address, message)
	return nil
}

// SMSNotifier sends notifications via SMS
type SMSNotifier struct {
	PhoneNumber string
}

// Notify sends an SMS notification
func (notifier *SMSNotifier) Notify(message string) error {
	fmt.Printf("Sending SMS to %s: %s\n", notifier.PhoneNumber, message)
	return nil
}

// Compile-time interface satisfaction checks
// These lines verify types implement Notifier at compile time, not runtime
var _ Notifier = (*EmailNotifier)(nil)
var _ Notifier = (*SMSNotifier)(nil)

// SendAlert sends a notification through any Notifier implementation
func SendAlert(notifier Notifier, message string) {
	notificationError := notifier.Notify(message)
	if notificationError != nil {
		fmt.Println("Notification failed:", notificationError)
	}
}

// DemonstrateSatisfaction shows polymorphism through interfaces
func DemonstrateSatisfaction() {
	emailNotifier := &EmailNotifier{Address: "user@example.com"}
	smsNotifier := &SMSNotifier{PhoneNumber: "+1234567890"}

	// Both types satisfy Notifier, so both can be passed to SendAlert
	SendAlert(emailNotifier, "Server is down!")
	SendAlert(smsNotifier, "Server is down!")
}
