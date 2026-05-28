#class_name PlayerSpriteManger
#extends TextureRect
#
## === Exported Properties ===
#
### Theme used to select a region from the texture
#@export var skin_theme: ManagerController.Themes
#
### X offset of the texture region
#@export var x_offset: int = 0
#
### Y offset of the texture region
#@export var y_offset: int = 0
#
### Width of the sprite region
#@export var width: int = 755
#
### Height of the sprite region (fixed typo: "hight" → "height")
#@export var height: int = 755
#
## === Lifecycle ===
#
#func _ready() -> void:
#	# Ensure the texture is unique to avoid shared modification
#	texture = texture.duplicate()
#
#func change_sprite():
#	match ManagerController.themeSelected:
#		ManagerController.Themes.NONE:
#			set_x_y_region(0, 0)
#		ManagerController.Themes.PINGPONG:
#			set_x_y_region(755.916, 0)
#		ManagerController.Themes.FOOTBALL:
#			set_x_y_region(1511.832, 0)
#		ManagerController.Themes.TENNIS:
#			set_x_y_region(2267.748, 0)
#		ManagerController.Themes.BOWLING:
#			set_x_y_region(3023.664, 0)
#		ManagerController.Themes.POOL:
#			set_x_y_region(3779.68, 0)
#		ManagerController.Themes.BASEBALL:
#			set_x_y_region(4535.596, 0)
#		ManagerController.Themes.BASKETBALL:
#			set_x_y_region(5291.412, 0)
#		ManagerController.Themes.PICKLEBALL:
#			set_x_y_region(6047.328, 0)
#		ManagerController.Themes.VOLEIBALL:
#			set_x_y_region(6803.244, 0)
#		ManagerController.Themes.AMERICANFOOTBALL:
#			set_x_y_region(7559.16, 0)
#		ManagerController.Themes.RUGBYBALL:
#			set_x_y_region(8315.076, 0)
#		ManagerController.Themes.MARBLE:
#			set_x_y_region(0, 755)
#		ManagerController.Themes.HOCKEYBALL:
#			set_x_y_region(0, 755)
#		ManagerController.Themes.BALLON:
#			set_x_y_region(0, 755)
#		ManagerController.Themes.BEACHBALL:
#			set_x_y_region(0, 755)
#
### Sets the theme locally (usually from a selector or manager)
#func set_local_theme(n_theme: ManagerController.Themes) -> void:
#	skin_theme = n_theme
#
#func set_x_y_region(x: int, y: int):
#	x_offset = x
#	y_offset = y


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
