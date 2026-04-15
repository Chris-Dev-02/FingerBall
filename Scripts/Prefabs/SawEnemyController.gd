class_name SawEnemy
extends CharacterBody2D


var speed: int
@onready var speeds = [1000, 1400, 1800, 2200, 2600]
@export var velocidad_rotacion := 2.0
@onready var sprite := $Sprite2D2


func _ready():
	calculate_speed()
	#velocity = Vector2(speed, 0).rotated(rotation)
	#velocity = Vector2(1,1).normalized() * speed
	velocity = Vector2.DOWN.rotated(rotation) * speed
	#velocity = Vector2(-200,-200).normalized() * speed


func _physics_process(delta):
	if ManagerController.isGameFinished == false:
		sprite.rotation += velocidad_rotacion * delta
		var collision = move_and_collide(velocity * delta)
		if collision:
			velocity = velocity.bounce(collision.get_normal())


func _on_visible_on_screen_enabler_2d_screen_exited():
	queue_free()


func calculate_speed():
	match ManagerController.difficulty:
		0:
			speed = speeds[0]
		1:
			speed = speeds[1]
		2:
			speed = speeds[2]
		3:
			speed = speeds[3]
		4:
			speed = speeds[4]
		5:
			speed = speeds[5]
	
	
