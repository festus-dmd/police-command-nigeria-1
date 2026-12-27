extends Node

signal mission_started(mission)
signal objective_completed(objective_name)
signal mission_completed(mission)
signal mission_failed(mission)

var missions: Dictionary = {}
var mission_history: Array = []

var active_mission_id = ""


func create_mission(
	mission_id: String,
	mission_name: String,
	objectives: Array,
	reward: int = 100
) -> bool:

	if mission_id.is_empty() or missions.has(mission_id):
		return false

	if objectives.is_empty():
		return false

	missions[mission_id] = {
		"id": mission_id,
		"name": mission_name,
		"objectives": objectives.duplicate(),
		"completed_objectives": [],
		"reward": reward,
		"status": "Available"
	}

	return true


func start_mission(mission_id: String) -> bool:
	if not missions.has(mission_id):
		return false

	if active_mission_id != "":
		return false

	var mission = missions[mission_id]

	if mission["status"] != "Available":
		return false

	mission["status"] = "Active"
	active_mission_id = mission_id

	mission_started.emit(mission.duplicate(true))
	return true


func complete_objective(objective_name: String) -> bool:
	if active_mission_id == "":
		return false

	var mission = missions[active_mission_id]

	if not mission["objectives"].has(objective_name):
		return false

	if mission["completed_objectives"].has(objective_name):
		return false

	mission["completed_objectives"].append(objective_name)

	objective_completed.emit(objective_name)

	if mission["completed_objectives"].size() == mission["objectives"].size():
		complete_mission()

	return true


func complete_mission() -> bool:
	if active_mission_id == "":
		return false

	var mission = missions[active_mission_id]

	mission["status"] = "Completed"

	mission_history.append(mission.duplicate(true))

	mission_completed.emit(mission.duplicate(true))

	active_mission_id = ""
	return true


func fail_mission() -> bool:
	if active_mission_id == "":
		return false

	var mission = missions[active_mission_id]

	mission["status"] = "Failed"

	mission_history.append(mission.duplicate(true))

	mission_failed.emit(mission.duplicate(true))

	active_mission_id = ""
	return true


func get_active_mission() -> Dictionary:
	if active_mission_id == "":
		return {}

	return missions[active_mission_id].duplicate(true)


func get_mission_history() -> Array:
	return mission_history.duplicate(true)


func get_mission_reward(mission_id: String) -> int:
	if not missions.has(mission_id):
		return 0

	return missions[mission_id]["reward"]
