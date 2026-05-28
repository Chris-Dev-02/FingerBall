class_name SelectDifficultyButton
extends Button

#===================================================================================================
# Export
#===================================================================================================
@export var difficulty_value: int
@export var fade_animation: String = "main_menu_fade_out"
# TODO Select animation player on the editor
@export var animation_player: AnimationPlayer

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	text = ManagerController.DIFFICULTY_NAMES[difficulty_value]

	if animation_player:
		animation_player.animation_finished.connect(_on_animation_finished)

#===================================================================================================
# Signals
#===================================================================================================
func _on_pressed() -> void:
	ManagerController.difficulty = difficulty_value

	if animation_player:
		animation_player.play(fade_animation)
	else:
		_start_game()


func _on_animation_finished(animation_name: String) -> void:
	if animation_name == fade_animation:
		_start_game()

#===================================================================================================
# Helpers
#===================================================================================================
func _start_game() -> void:
	ManagerController.go_to_gameplay_level()
