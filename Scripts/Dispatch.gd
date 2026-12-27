
extends Node

signal incident_created(incident)
signal incident_assigned(incident)
signal incident_completed(incident)

var incidents = []
var next_incident_id = 1

var incident_types = [
    "Traffic Accident",
    "Public Disturbance",
    "Missing Person",
    "Suspicious Activity",
    "Theft Report",
    "Emergency Assistance",
    "Stolen Vehicle Report",
    "Bank Robbery",
    "Murder Investigation",
    "Road Blockade",
    "Public Protest",
    "Crowd Control"
]


func create_incident(type: String, location: String, description: String):
    if not incident_types.has(type):
        return {}

    var incident = {
        "id": next_incident_id,
        "type": type,
        "location": location,
        "description": description,
        "status": "Pending",
        "assigned_officer": "",
        "completed": false
    }

    next_incident_id += 1
    incidents.append(incident)

    incident_created.emit(incident)
    return incident


func assign_incident(incident_id: int, officer_name: String):
    for incident in incidents:
        if incident["id"] == incident_id and incident["status"] == "Pending":
            incident["assigned_officer"] = officer_name
            incident["status"] = "Assigned"
            incident_assigned.emit(incident)
            return true

    return false


func complete_incident(incident_id: int):
    for incident in incidents:
        if incident["id"] == incident_id and incident["status"] == "Assigned":
            incident["status"] = "Completed"
            incident["completed"] = true
            incident_completed.emit(incident)
            return true

    return false


func get_all_incidents():
    return incidents


func get_pending_incidents():
    var pending = []

    for incident in incidents:
        if incident["status"] == "Pending":
            pending.append(incident)

    return pending
