class_name Coin
extends Area2D

#===================================================================================================
# Signals
#===================================================================================================
func _on_area_entered(area: Area2D) -> void:
	if area is PlayerCollisionController:
		ManagerController.points_earned += 1
		print(str(ManagerController.points_earned))
		queue_free()
