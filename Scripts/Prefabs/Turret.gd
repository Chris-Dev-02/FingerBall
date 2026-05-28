#class_name Turret
#extends Node2D
#
#
#@export var bullet : PackedScene
#@onready var animPlayer = $AnimationPlayer
#@onready var pos = $Sprites/Marker2D
#@onready var reloadTimer = $Timer
#var player: Node2D
#
#
#func _ready():
#	ManagerController.inform_game_is_over.connect(_on_game_over)
#	if ManagerController.difficulty == 4:
#		animPlayer.play("idle")
#		player = get_tree().get_first_node_in_group("player")
#	else:
#		animPlayer.play("rotate_turret")
#
#
#func _physics_process(_delta):
#	if ManagerController.isGameFinished == false and ManagerController.difficulty >= 4:
#		if is_instance_valid(player):
#			look_at(player.position)
#
#
#func shoot():
#	if bullet and ManagerController.isGameFinished  == false:
#		var bulletIns : Node2D = bullet.instantiate()
#
#		bulletIns.global_position = pos.global_position
#		bulletIns.rotation = pos.global_rotation
#
#		ManagerController.totalBallCounter += 1
#		ManagerController.currentBallCounter += 1
#
#		get_tree().current_scene.add_child(bulletIns)
#
#
#func _on_timer_timeout():
#	shoot()
#
#
#func _on_game_over():
#	animPlayer.stop()


class_name Turret
extends Node2D

#===================================================================================================
# Export
#===================================================================================================
@export var projectile_scene: PackedScene

#===================================================================================================
# Nodes
#===================================================================================================
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var muzzle: Marker2D = $Sprites/Marker2D
@onready var reload_timer: Timer = $Timer

#===================================================================================================
# Runtime
#===================================================================================================
var player: Node2D

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	ManagerController.game_over_emitted.connect(_on_game_over)

	if ManagerController.difficulty == 4:
		animation_player.play("idle")
		player = get_tree().get_first_node_in_group("player") as Node2D
	else:
		animation_player.play("rotate_turret")

#===================================================================================================
# Physics
#===================================================================================================
func _physics_process(_delta: float) -> void:
	if ManagerController.is_game_finished:
		return

	if ManagerController.difficulty >= 4 and is_instance_valid(player):
		look_at(player.global_position)

#===================================================================================================
# Shooting
#===================================================================================================
func shoot() -> void:
	if not projectile_scene or ManagerController.is_game_finished:
		return
	
	
	var projectile: Node2D = projectile_scene.instantiate()
	
	projectile.global_position = muzzle.global_position
	projectile.rotation = muzzle.global_rotation
	
	# Stats (renombrado conceptual: obstacles)
	ManagerController.total_obstacles_spawned += 1
	ManagerController.current_obstacle_count += 1
	
	get_tree().current_scene.add_child(projectile)

#===================================================================================================
# Signals
#===================================================================================================
func _on_timer_timeout() -> void:
	shoot()


func _on_game_over() -> void:
	animation_player.stop()
	reload_timer.stop()
