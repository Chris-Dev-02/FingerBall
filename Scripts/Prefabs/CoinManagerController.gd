class_name CoinController
extends Node2D

#===================================================================================================
# Export
#===================================================================================================
@export var coin_scene: PackedScene

@export var min_x: int
@export var max_x: int
@export var min_y: int
@export var max_y: int

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	randomize()

#===================================================================================================
# Spawning
#===================================================================================================
func _on_timer_timeout() -> void:
	if ManagerController.is_game_finished:
		return
	
	if not coin_scene:
		return

	var coin_instance: Node2D = coin_scene.instantiate()

	var random_x: int = randi_range(min_x, max_x)
	var random_y: int = randi_range(min_y, max_y)

	coin_instance.global_position = Vector2(random_x, random_y)

	get_tree().current_scene.add_child(coin_instance)
