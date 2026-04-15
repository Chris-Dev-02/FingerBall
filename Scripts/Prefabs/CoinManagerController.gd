class_name CoinController
extends Node2D


@export var coin : PackedScene
var rand_x: int
var rand_y: int
@export var leftMarginX: int
@export var rightMarginX: int
@export var leftMarginY: int
@export var rightMarginY: int


func _ready():
	randomize()


func _on_timer_timeout():
	if ManagerController.isGameFinished == false:
		var coinIns: Node2D = coin.instantiate()
		
		rand_x = randi_range(leftMarginX, rightMarginX)
		rand_y = randi_range(leftMarginY, rightMarginY)
		
		coinIns.global_position = Vector2(rand_x, rand_y)
		get_tree().current_scene.add_child(coinIns)
