class_name Turret
extends Node2D


@export var bullet : PackedScene
@onready var animPlayer = $AnimationPlayer
@onready var pos = $Sprites/Marker2D
@onready var reloadTimer = $Timer
var player: Node2D


func _ready():
	ManagerController.inform_game_is_over.connect(_on_game_over)
	if ManagerController.difficulty == 4:
		animPlayer.play("idle")
		player = get_tree().get_first_node_in_group("player")
	else:
		animPlayer.play("rotate_turret")


func _physics_process(_delta):
	if ManagerController.isGameFinished == false and ManagerController.difficulty >= 4:
		if is_instance_valid(player):
			look_at(player.position)


func shoot():
	if bullet and ManagerController.isGameFinished  == false:
		var bulletIns : Node2D = bullet.instantiate()
		
		bulletIns.global_position = pos.global_position
		bulletIns.rotation = pos.global_rotation
		
		ManagerController.totalBallCounter += 1
		ManagerController.currentBallCounter += 1
		
		get_tree().current_scene.add_child(bulletIns)


func _on_timer_timeout():
	shoot()


func _on_game_over():
	animPlayer.stop()
