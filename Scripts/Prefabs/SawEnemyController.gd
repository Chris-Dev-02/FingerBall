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
