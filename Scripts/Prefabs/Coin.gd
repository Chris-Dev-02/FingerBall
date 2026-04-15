class_name Coin
extends Area2D


func _on_area_entered(area):
	if area is PlayerCollisionManager:
		ManagerController.pointsCounter += 1
		queue_free()
