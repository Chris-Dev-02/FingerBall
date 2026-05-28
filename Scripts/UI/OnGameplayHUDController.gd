class_name GameplayHUD
extends CanvasLayer

#===================================================================================================
# Nodes
#===================================================================================================
@onready var game_over_screen: Control = $GameOver
@onready var animation_player: AnimationPlayer = $AnimationPlayer

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	ManagerController.game_over_emitted.connect(_on_game_over)

	if animation_player:
		animation_player.animation_finished.connect(_on_animation_finished)

#===================================================================================================
# UI Actions
#===================================================================================================
func _on_play_again_button_pressed() -> void:
	await _play_fade_out()
	ManagerController.reload_game_level()


func _on_return_main_menu_button_pressed() -> void:
	await _play_fade_out()
	game_over_screen.visible = false
	ManagerController.go_to_main_menu()

#===================================================================================================
# Game Events
#===================================================================================================
func _on_game_over() -> void:
	game_over_screen.visible = true
	animation_player.play("game_over_fade_in")

#===================================================================================================
# Helpers
#===================================================================================================
func _play_fade_out() -> void:
	if not animation_player:
		return

	animation_player.play("game_over_fade_out")
	await animation_player.animation_finished


func _on_animation_finished(_anim_name: String) -> void:
	pass
