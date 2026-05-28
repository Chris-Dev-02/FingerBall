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
