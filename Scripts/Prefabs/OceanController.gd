extends Node2D

func _ready():
	if ManagerController.themeSelected != ManagerController.Themes.BEACHBALL:
		visible = false
		return
	else:
		$AnimationPlayer.play("WavesEffectsAnimation")
		$AnimationPlayer2.play("Waves")
