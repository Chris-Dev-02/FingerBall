class_name MenuNavigationButton
extends Button

#===================================================================================================
# Export
#===================================================================================================
@export var target_menu: Control
@export var current_menu: Control

#===================================================================================================
# Signals
#===================================================================================================
func _on_pressed() -> void:
	if current_menu:
		current_menu.visible = false

	if target_menu:
		target_menu.visible = true
