#class_name ThemeSprite
#extends Sprite2D
#
#
## Called when the node enters the scene tree for the first time.
#func _ready():
#	ManagerController.theme_has_changed.connect(_on_change_theme)
#	_on_change_theme()
#
#
#func _on_change_theme():
#	frame = ManagerController.themeSelected
#

class_name ThemeSprite
extends Sprite2D

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	ManagerController.theme_changed.connect(_on_theme_changed)
	_update_sprite()

#===================================================================================================
# Theme Handling
#===================================================================================================
func _on_theme_changed(_theme: int) -> void:
	_update_sprite()


func _update_sprite() -> void:
	frame = ManagerController.selected_theme
