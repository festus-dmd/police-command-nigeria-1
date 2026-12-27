
extends Node

signal search_completed(result)

var vehicle_records = {
    "LAG-204-AB": {
        "make": "Toyota",
        "model": "Corolla",
        "colour": "Black",
        "owner": "Chinedu Okafor",
        "registration": "Valid",
        "roadworthiness": "Valid",
        "stolen": false
    },
    "ABJ-518-CD": {
        "make": "Honda",
        "model": "Accord",
        "colour": "Silver",
        "owner": "Amina Bello",
        "registration": "Valid",
        "roadworthiness": "Expired",
        "stolen": true
    },
    "KAN-730-EF": {
        "make": "Toyota",
        "model": "Hilux",
        "colour": "White",
        "owner": "Musa Ibrahim",
        "registration": "Valid",
        "roadworthiness": "Valid",
        "stolen": false
    }
}


func search_vehicle(registration_number: String):
    var plate = registration_number.strip_edges().to_upper()

    if vehicle_records.has(plate):
        var result = vehicle_records[plate].duplicate(true)
        result["plate"] = plate
        search_completed.emit(result)
        return result

    var result = {
        "plate": plate,
        "found": false,
        "message": "Vehicle not found in the database."
    }

    search_completed.emit(result)
    return result


func register_vehicle(plate: String, details: Dictionary):
    var registration = plate.strip_edges().to_upper()

    if registration.is_empty():
        return false

    vehicle_records[registration] = details.duplicate(true)
    return true


func report_vehicle_stolen(plate: String):
    var registration = plate.strip_edges().to_upper()

    if vehicle_records.has(registration):
        vehicle_records[registration]["stolen"] = true
        return true

    return false


func clear_stolen_report(plate: String):
    var registration = plate.strip_edges().to_upper()

    if vehicle_records.has(registration):
        vehicle_records[registration]["stolen"] = false
        return true

    return false
