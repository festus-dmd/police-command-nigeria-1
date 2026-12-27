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

func _ready():
    print("POLICE COMMAND: NIGERIA")
    print("Starting region: ", current_region)
    print("Available regions: ", REGIONS)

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
