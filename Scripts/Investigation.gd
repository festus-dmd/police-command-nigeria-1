
extends Node

signal case_created(case_data)
signal evidence_added(case_data)
signal case_closed(case_data)

var cases = []
var next_case_id = 1


func create_case(case_name: String, case_type: String, location: String):
    var case_data = {
        "id": next_case_id,
        "name": case_name,
        "type": case_type,
        "location": location,
        "status": "Open",
        "evidence": [],
        "assigned_officer": "",
        "notes": []
    }

    next_case_id += 1
    cases.append(case_data)
    case_created.emit(case_data)

    return case_data


func assign_case(case_id: int, officer_name: String):
    for case_data in cases:
        if case_data["id"] == case_id and case_data["status"] == "Open":
            case_data["assigned_officer"] = officer_name
            return true

    return false


func add_evidence(case_id: int, evidence_name: String, description: String):
    for case_data in cases:
        if case_data["id"] == case_id and case_data["status"] == "Open":
            var evidence = {
                "name": evidence_name,
                "description": description,
                "documented": true
            }

            case_data["evidence"].append(evidence)
            evidence_added.emit(case_data)
            return true

    return false


func add_case_note(case_id: int, note: String):
    for case_data in cases:
        if case_data["id"] == case_id and case_data["status"] == "Open":
            case_data["notes"].append(note)
            return true

    return false


func close_case(case_id: int):
    for case_data in cases:
        if case_data["id"] == case_id and case_data["status"] == "Open":
            case_data["status"] = "Closed"
            case_closed.emit(case_data)
            return true

    return false


func get_all_cases():
    return cases


func get_open_cases():
    var open_cases = []

    for case_data in cases:
        if case_data["status"] == "Open":
            open_cases.append(case_data)

    return open_cases
