#class_name PlayerCollisionManager
#extends Area2D
#
#
#func _on_body_entered(body: Node2D):
#	if body is SawEnemy or body is StaticBody2D:
#		ManagerController.game_over()
#
#
#func _on_area_entered(area):
#	if area is TurretCollision:
#		ManagerController.game_over()


class_name PlayerCollisionController
extends Area2D

#===================================================================================================
# Signals
#===================================================================================================
func _on_body_entered(body: Node2D) -> void:
	if _is_lethal_body(body):
		ManagerController.game_over()


func _on_area_entered(area: Area2D) -> void:
	if _is_lethal_area(area):
		ManagerController.game_over()

#===================================================================================================
# Helpers
#===================================================================================================
func _is_lethal_body(body: Node2D) -> bool:
	return body is SawEnemy or body is StaticBody2D


func _is_lethal_area(area: Area2D) -> bool:
	return area is TurretCollision
