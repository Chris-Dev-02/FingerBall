#class_name SawEnemy
#extends CharacterBody2D
#
#
#var speed: int
#@onready var speeds = [1000, 1400, 1800, 2200, 2600]
#@export var velocidad_rotacion := 2.0
#@onready var sprite := $Sprite2D2
#
#
#func _ready():
#	calculate_speed()
#	#velocity = Vector2(speed, 0).rotated(rotation)
#	#velocity = Vector2(1,1).normalized() * speed
#	velocity = Vector2.DOWN.rotated(rotation) * speed
#	#velocity = Vector2(-200,-200).normalized() * speed
#
#
#func _physics_process(delta):
#	if ManagerController.isGameFinished == false:
#		sprite.rotation += velocidad_rotacion * delta
#		var collision = move_and_collide(velocity * delta)
#		if collision:
#			velocity = velocity.bounce(collision.get_normal())
#
#
#func _on_visible_on_screen_enabler_2d_screen_exited():
#	queue_free()
#
#
#func calculate_speed():
#	match ManagerController.difficulty:
#		0:
#			speed = speeds[0]
#		1:
#			speed = speeds[1]
#		2:
#			speed = speeds[2]
#		3:
#			speed = speeds[3]
#		4:
#			speed = speeds[4]
#		5:
#			speed = speeds[5]
#
#


class_name SawEnemy
extends CharacterBody2D

#===================================================================================================
# Constants / Config
#===================================================================================================
@export var rotation_speed: float = 2.0

const SPEEDS_BY_DIFFICULTY: Array[float] = [
	1000.0,
	1400.0,
	1800.0,
	2200.0,
	2600.0,
	3000.0 
]

#===================================================================================================
# Nodes
#===================================================================================================
@onready var sprite: Sprite2D = $Sprite2D2

#===================================================================================================
# Runtime Variables
#===================================================================================================
var speed: float = 0.0

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	speed = _get_speed_from_difficulty()

	velocity = Vector2.DOWN.rotated(rotation) * speed

#===================================================================================================
# Physics
#===================================================================================================
func _physics_process(delta: float) -> void:
	if ManagerController.is_game_finished:
		return

	sprite.rotation += rotation_speed * delta

	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())

#===================================================================================================
# Signals
#===================================================================================================
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()

#===================================================================================================
# Helpers
#===================================================================================================
func _get_speed_from_difficulty() -> float:
	var difficulty: int = ManagerController.difficulty

	if difficulty >= 0 and difficulty < SPEEDS_BY_DIFFICULTY.size():
		return SPEEDS_BY_DIFFICULTY[difficulty]

	# Fallback por seguridad
	return SPEEDS_BY_DIFFICULTY[0]
