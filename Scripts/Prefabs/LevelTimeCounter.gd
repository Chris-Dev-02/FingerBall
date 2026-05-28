#class_name LevelTimeCounter
#extends Timer
#
#
#func _on_timeout():
#	if ManagerController.isGameFinished == false:
#		ManagerController.timeCounter += 1


class_name LevelTimeCounter
extends Timer

#===================================================================================================
# Signals
#===================================================================================================
func _on_timeout() -> void:
	if ManagerController.is_game_finished:
		return

	ManagerController.time_survived += 1
