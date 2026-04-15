class_name ThemeSprite
extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	ManagerController.theme_has_changed.connect(_on_change_theme)
	_on_change_theme()


func _on_change_theme():
	frame = ManagerController.themeSelected

