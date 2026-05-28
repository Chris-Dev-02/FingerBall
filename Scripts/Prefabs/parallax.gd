#class_name Parallax extends ParallaxBackground
#
#@export var speed : int = 100
#
#func _ready():
#	if ManagerController.themeSelected != ManagerController.Themes.BALLON:
#		visible = false
#		print("This element is not visible when the theme selected is not ballon")
#		return
#	print("This element is visible when the theme selected is ballon")
#
#func _physics_process(delta):
#	scroll_base_offset += Vector2(-1, 0) * speed * delta

class_name ParallaxController
extends ParallaxBackground

#===================================================================================================
# Export
#===================================================================================================
@export var scroll_speed: float = 100.0

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	_update_visibility()

#===================================================================================================
# Process
#===================================================================================================
func _physics_process(delta: float) -> void:
	if not visible:
		return

	scroll_base_offset += Vector2.LEFT * scroll_speed * delta

#===================================================================================================
# Helpers
#===================================================================================================
func _update_visibility() -> void:
	var selected_theme: int = ManagerController.selected_theme

	visible = selected_theme == ManagerController.Themes.BALLON
