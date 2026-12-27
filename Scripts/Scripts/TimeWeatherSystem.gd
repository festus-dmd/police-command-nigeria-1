extends Node

signal time_changed(hour, minute)
signal weather_changed(weather)

var game_hour: float = 8.0
var day_number: int = 1

@export var time_speed: float = 60.0

var weather_types = [
	"Sunny",
	"Cloudy",
	"Rainy",
	"Stormy",
	"Foggy"
]

var current_weather = "Sunny"
var weather_timer = 0.0
var weather_change_interval = 300.0


func _process(delta):
	advance_time(delta)
	update_weather(delta)


func advance_time(delta: float):
	game_hour += (delta * time_speed) / 3600.0

	if game_hour >= 24.0:
		game_hour -= 24.0
		day_number += 1

	var hour = int(game_hour)
	var minute = int((game_hour - hour) * 60.0)

	time_changed.emit(hour, minute)


func update_weather(delta: float):
	weather_timer += delta

	if weather_timer >= weather_change_interval:
		weather_timer = 0.0
		change_weather()


func change_weather():
	var previous_weather = current_weather

	while current_weather == previous_weather:
		current_weather = weather_types.pick_random()

	weather_changed.emit(current_weather)
	print("Weather changed: ", current_weather)


func set_weather(weather: String):
	if weather_types.has(weather):
		current_weather = weather
		weather_changed.emit(current_weather)


func set_game_time(hour: int, minute: int = 0):
	if hour < 0 or hour > 23:
		return

	if minute < 0 or minute > 59:
		return

	game_hour = hour + float(minute) / 60.0


func get_formatted_time() -> String:
	var hour = int(game_hour)
	var minute = int((game_hour - hour) * 60.0)

	return "%02d:%02d" % [hour, minute]


func get_day_number() -> int:
	return day_number


func get_current_weather() -> String:
	return current_weather


func is_night() -> bool:
	return game_hour < 6.0 or game_hour >= 19.0
