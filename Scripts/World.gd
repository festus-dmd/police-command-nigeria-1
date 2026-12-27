
extends Node3D

const REGIONS = [
    "Lagos",
    "Abuja",
    "Kano",
    "Port Harcourt",
    "Rural Nigeria"
]

var current_region = "Lagos"
var unlocked_regions = ["Lagos"]

# POLICE DUTY SYSTEM
var duty_types = [
    "Street Patrol",
    "Traffic Control",
    "Incident Response",
    "Investigation",
    "Community Policing"
]

var current_duty = ""
var duty_active = false
var completed_duties = 0


func _ready():
    print("POLICE COMMAND: NIGERIA")
    print("Starting region: ", current_region)
    print("Available regions: ", REGIONS)
    print("Police duty system ready.")


# REGION MANAGEMENT
func unlock_region(region_name: String):
    if REGIONS.has(region_name) and not unlocked_regions.has(region_name):
        unlocked_regions.append(region_name)
        print("New region unlocked: ", region_name)


func change_region(region_name: String):
    if unlocked_regions.has(region_name):
        current_region = region_name
        print("Now entering: ", current_region)
    else:
        print("This region is locked.")


func get_unlocked_regions():
    return unlocked_regions


# POLICE DUTY MANAGEMENT
func assign_duty(duty_name: String):
    if not duty_types.has(duty_name):
        print("Invalid duty assignment.")
        return

    if duty_active:
        print("Complete your current duty first.")
        return

    current_duty = duty_name
    duty_active = true
    print("New duty assigned: ", current_duty)


func complete_duty(player: CharacterBody3D):
    if not duty_active:
        print("There is no active duty.")
        return

    if player.has_method("add_career_points"):
        player.add_career_points(100)

    completed_duties += 1
    print("Duty completed: ", current_duty)
    print("Total completed duties: ", completed_duties)

    current_duty = ""
    duty_active = false


func cancel_duty():
    if duty_active:
        print("Duty cancelled: ", current_duty)
        current_duty = ""
        duty_active = false


func get_current_duty():
    return current_duty


func get_completed_duties():
    return completed_duties
