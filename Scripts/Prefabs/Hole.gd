#class_name Hole
#extends Area2D
#
#
#@export var activated: bool
#@onready var sprite = $Sprite2D
#@onready var collision = $CollisionShape2D
#
#func _ready():
#	activate_hole()
#
#
#func _on_body_entered(body):
#	if body is SawEnemy and activated:
#		ManagerController.currentBallCounter -= 1
#		print("Saw enemy overlaped")
#		body.queue_free()
#
#
#func deactivate_hole():
#	activated = false
#	sprite.visible = false
#	collision.disabled = true
#
#func activate_hole():
#	activated = true
#	sprite.visible = true
#	collision.disabled = false
#
#
#func _on_timer_timeout():
#	if ManagerController.isGameFinished == false:
#		if activated == true:
#			deactivate_hole()
#		else:
#			activate_hole()

class_name Hole
extends Area2D

#===================================================================================================
# Export
#===================================================================================================
@export var is_active: bool = true

#===================================================================================================
# Nodes
#===================================================================================================
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	_update_state()

#===================================================================================================
# Signals
#===================================================================================================
func _on_body_entered(body: Node2D) -> void:
	if not is_active:
		return

	if body is SawEnemy:
		ManagerController.current_obstacle_count -= 1
		body.queue_free()

#===================================================================================================
# State Management
#===================================================================================================
func activate() -> void:
	is_active = true
	_update_state()


func deactivate() -> void:
	is_active = false
	_update_state()


func _update_state() -> void:
	sprite.visible = is_active
	collision.disabled = not is_active

#===================================================================================================
# Timer
#===================================================================================================
func _on_timer_timeout() -> void:
	if ManagerController.is_game_finished:
		return

	if is_active:
		deactivate()
	else:
		activate()
