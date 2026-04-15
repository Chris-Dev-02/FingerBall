class_name OnGameplayHUD
extends CanvasLayer


@onready var gameOverScreen = $GameOver
@onready var anim_player = $AnimationPlayer


func _ready():
	ManagerController.inform_game_is_over.connect(_on_game_over)
	if anim_player:
		anim_player.animation_finished.connect(_on_animation_finished)


func _on_play_again_button_pressed():
	anim_player.play("game_over_fade_out")
	await anim_player.animation_finished
	ManagerController.reload_game_level()


func _on_return_main_menu_button_pressed():
	anim_player.play("game_over_fade_out")
	await anim_player.animation_finished
	gameOverScreen.visible = false
	ManagerController.go_back_to_main_menu_level()


func _on_animation_finished(anim_name: String):
	pass
	#if anim_name == "game_over_fade_out":
	#	gameOverScreen.visible = false
	#	ManagerController.go_back_to_main_menu_level()


func _on_game_over():
	gameOverScreen.visible = true
	anim_player.play("game_over_fade_in")
