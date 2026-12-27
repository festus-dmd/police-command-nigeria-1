extends Node

signal balance_changed(new_balance)
signal transaction_completed(transaction)

var account_balance: int = 0
var account_number: String = "PCN-2027-0001"

var transaction_history: Array = []


func deposit(amount: int, economy: Node) -> bool:
	if amount <= 0:
		return false

	if not economy.spend_money(amount, "Bank deposit"):
		return false

	account_balance += amount

	record_transaction("Deposit", amount)
	return true


func withdraw(amount: int, economy: Node) -> bool:
	if amount <= 0 or account_balance < amount:
		return false

	account_balance -= amount

	if not economy.add_money(amount, "Bank withdrawal"):
		account_balance += amount
		return false

	record_transaction("Withdrawal", amount)
	return true


func transfer(amount: int, destination: Node) -> bool:
	if amount <= 0 or account_balance < amount:
		return false

	account_balance -= amount
	destination.account_balance += amount

	record_transaction("Transfer", amount)
	destination.record_transaction("Transfer received", amount)

	return true


func record_transaction(transaction_type: String, amount: int):
	var transaction = {
		"type": transaction_type,
		"amount": amount,
		"balance": account_balance,
		"date": Time.get_datetime_string_from_system()
	}

	transaction_history.append(transaction)

	balance_changed.emit(account_balance)
	transaction_completed.emit(transaction)


func get_balance() -> int:
	return account_balance


func get_account_number() -> String:
	return account_number


func get_transaction_history() -> Array:
	return transaction_history.duplicate(true)
