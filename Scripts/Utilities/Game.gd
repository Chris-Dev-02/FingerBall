#class_name Game
#extends Resource
#
#
#var pointsAvailable: int = 0
#var maxTimeGame: int = 0
#var themesUnlocked: Array[ManagerController.Themes]


class_name Game
extends Resource

#===================================================================================================
# Currency / Progression
#===================================================================================================
@export var total_points: int = 0

#===================================================================================================
# Unlocks
#===================================================================================================
@export var themes_unlocked: Array[ManagerController.Themes] = [ManagerController.Themes.NONE]
@export var selected_theme: ManagerController.Themes = ManagerController.Themes.NONE

#===================================================================================================
# Records
#===================================================================================================
@export var best_time: int = 0
@export var max_obstacles_in_run: int = 0

#===================================================================================================
# Run Aggregation
#===================================================================================================
func add_run(points: int, time: int, obstacles: int) -> void:
	total_points += points

	if time > best_time:
		best_time = time

	if obstacles > max_obstacles_in_run:
		max_obstacles_in_run = obstacles


func unlock_theme(theme: ManagerController.Themes) -> void:
	if theme in themes_unlocked:
		return

	themes_unlocked.append(theme)
