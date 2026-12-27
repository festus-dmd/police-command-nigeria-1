extends Node

signal complaint_filed(complaint)
signal investigation_started(case_id)
signal investigation_completed(case_id)
signal penalty_issued(penalty)

var complaints: Array = []
var investigations: Array = []
var disciplinary_records: Array = []

var next_complaint_id = 1
var next_case_id = 1


func file_complaint(officer_name: String, reason: String):
	if officer_name.is_empty() or reason.is_empty():
		return {}

	var complaint = {
		"id": next_complaint_id,
		"officer": officer_name,
		"reason": reason,
		"status": "Pending"
	}

	next_complaint_id += 1
	complaints.append(complaint)
	complaint_filed.emit(complaint)

	return complaint


func start_investigation(complaint_id: int):
	for complaint in complaints:
		if complaint["id"] == complaint_id:
			if complaint["status"] != "Pending":
				return false

			complaint["status"] = "Under Investigation"

			var case = {
				"id": next_case_id,
				"complaint_id": complaint_id,
				"officer": complaint["officer"],
				"status": "Open"
			}

			next_case_id += 1
			investigations.append(case)

			investigation_started.emit(case["id"])
			return true

	return false


func complete_investigation(case_id: int, finding: String):
	for case in investigations:
		if case["id"] == case_id and case["status"] == "Open":
			case["status"] = "Completed"
			case["finding"] = finding

			for complaint in complaints:
				if complaint["id"] == case["complaint_id"]:
					complaint["status"] = "Resolved"

			investigation_completed.emit(case_id)
			return true

	return false


func issue_penalty(officer_name: String, penalty: String):
	var record = {
		"officer": officer_name,
		"penalty": penalty,
		"date": Time.get_datetime_string_from_system()
	}

	disciplinary_records.append(record)
	penalty_issued.emit(record)

	return true


func get_complaints() -> Array:
	return complaints.duplicate(true)


func get_investigations() -> Array:
	return investigations.duplicate(true)


func get_disciplinary_records() -> Array:
	return disciplinary_records.duplicate(true)
