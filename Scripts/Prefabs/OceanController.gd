#extends Node2D
#
#func _ready():
#	if ManagerController.themeSelected != ManagerController.Themes.BEACHBALL:
#		visible = false
#		return
#	else:
#		$AnimationPlayer.play("WavesEffectsAnimation")
#		$AnimationPlayer2.play("Waves")

class_name BeachBallThemeController
extends Node2D

#===================================================================================================
# Nodes
#===================================================================================================
@onready var wave_effects_animation_player: AnimationPlayer = $AnimationPlayer
@onready var waves_animation_player: AnimationPlayer = $AnimationPlayer2

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	if ManagerController.selected_theme != ManagerController.Themes.BEACHBALL:
		visible = false
		return

	wave_effects_animation_player.play("WavesEffectsAnimation")
	waves_animation_player.play("Waves")
