extends Node

signal money_changed(new_balance)
signal transaction_completed(description, amount)

var starting_money: int = 500000000
var balance: int = 5000000

var transaction_history: Array = []


func add_money(amount: int, description: String = "Payment"):
	if amount <= 0:
		return false

	balance += amount

	record_transaction(description, amount)
	money_changed.emit(balance)

	return true


func spend_money(amount: int, description: String = "Purchase"):
	if amount <= 0:
		return false

	if balance < amount:
		print("Insufficient funds.")
		return false

	balance -= amount

	record_transaction(description, -amount)
	money_changed.emit(balance)

	return true


func record_transaction(description: String, amount: int):
	var transaction = {
		"description": description,
		"amount": amount,
		"balance_after": balance,
		"time": Time.get_unix_time_from_system()
	}

	transaction_history.append(transaction)

	transaction_completed.emit(description, amount)


func get_balance() -> int:
	return balance


func get_transaction_history() -> Array:
	return transaction_history


func reset_economy():
	balance = starting_money
	transaction_history.clear()
	money_changed.emit(balance)
