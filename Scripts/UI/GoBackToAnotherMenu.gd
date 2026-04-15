extends Button

@export var menuToGoBack : Control
@export var currentMenu : Control

func _on_pressed():
	currentMenu.visible = false
	menuToGoBack.visible = true
