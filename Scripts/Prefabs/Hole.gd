class_name Hole
extends Area2D


@export var activated: bool
@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D

func _ready():
	activate_hole()


func _on_body_entered(body):
	if body is SawEnemy and activated:
		ManagerController.currentBallCounter -= 1
		print("Saw enemy overlaped")
		body.queue_free()


func deactivate_hole():
	activated = false
	sprite.visible = false
	collision.disabled = true

func activate_hole():
	activated = true
	sprite.visible = true
	collision.disabled = false


func _on_timer_timeout():
	if ManagerController.isGameFinished == false:
		if activated == true:
			deactivate_hole()
		else:
			activate_hole()
