class_name PlayerCollisionManager
extends Area2D


func _on_body_entered(body: Node2D):
	if body is SawEnemy or body is StaticBody2D:
		ManagerController.game_over()


func _on_area_entered(area):
	if area is TurretCollision:
		ManagerController.game_over()
