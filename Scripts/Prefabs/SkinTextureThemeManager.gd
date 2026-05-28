class_name PlayerSpriteManager
extends TextureRect

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	texture = texture.duplicate()
	ManagerController.theme_changed.connect(_on_theme_changed)
	_update_sprite()

#===================================================================================================
# Theme Handling
#===================================================================================================
func _on_theme_changed(_theme: int) -> void:
	_update_sprite()


func _update_sprite() -> void:
	var region: Rect2 = ThemeAtlasHelper.get_region(ManagerController.selected_theme)
	texture.region = region
