package structs

import (
	"errors"
	"fmt"
)

// BankAccount represents a simple bank account
type BankAccount struct {
	accountHolder string
	balance       float64
	isActive      bool
}

// NewBankAccount creates a validated BankAccount — Go's constructor pattern
func NewBankAccount(holder string, initialDeposit float64) (*BankAccount, error) {
	if holder == "" {
		return nil, errors.New("account holder name is required")
	}
	if initialDeposit < 0 {
		return nil, errors.New("initial deposit cannot be negative")
	}

	return &BankAccount{
		accountHolder: holder,
		balance:       initialDeposit,
		isActive:      true,
	}, nil
}

// Deposit adds funds to the account
func (account *BankAccount) Deposit(amount float64) error {
	if amount <= 0 {
		return errors.New("deposit amount must be positive")
	}
	account.balance += amount
	return nil
}

// GetBalance returns the current balance
func (account *BankAccount) GetBalance() float64 {
	return account.balance
}

// GetHolder returns the account holder name
func (account *BankAccount) GetHolder() string {
	return account.accountHolder
}

// DemonstrateConstructor shows the constructor pattern with validation
func DemonstrateConstructor() {
	account, creationError := NewBankAccount("Alice", 1000)
	if creationError != nil {
		fmt.Println("Error:", creationError)
		return
	}

	fmt.Println("Account holder:", account.GetHolder())
	fmt.Println("Balance:", account.GetBalance())

	depositError := account.Deposit(500)
	if depositError != nil {
		fmt.Println("Deposit error:", depositError)
		return
	}
	fmt.Println("After deposit:", account.GetBalance())

	// Try creating an invalid account
	_, invalidError := NewBankAccount("", 100)
	fmt.Println("Invalid account error:", invalidError)
}
