class_name LevelTimeCounter
extends Timer


func _on_timeout():
	if ManagerController.isGameFinished == false:
		ManagerController.timeCounter += 1
