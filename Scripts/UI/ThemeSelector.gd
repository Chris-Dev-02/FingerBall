class_name ThemeSelector
extends Control

#===================================================================================================
# Export
#===================================================================================================
#@export var local_theme: ManagerController.Themes = ManagerController.Themes.NONE
#@export var theme_name: String
#@export var value: int = 0
@export var theme_data: ThemeData

## Panel that handles the unlock UI
@export var unlock_panel: Control

#===================================================================================================
# Nodes
#===================================================================================================
@onready var background: TextureRect = $BackgroundTexture
@onready var unlock_button: Button = $MainButton/HBoxContainer/VBoxContainer/Control/UnlockButton
@onready var select_theme_button: Button = $MainButton/HBoxContainer/VBoxContainer/Control/SelectThemeButton
@onready var theme_texture: ThemeTexture = $MainButton/HBoxContainer/ThemeTexture
@onready var title: Label = $MainButton/HBoxContainer/VBoxContainer/LabelTitle
@onready var label_price: Label = $MainButton/HBoxContainer/VBoxContainer/HBoxContainer/LabelPrice

#===================================================================================================
# Runtime
#===================================================================================================
var selected: bool = false
var unlocked: bool = true

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	theme_texture.apply_theme(theme_data.theme)
	
	title.text = theme_data.display_name
	label_price.text = str(theme_data.unlock_price)
	
	check_if_theme_is_unlocked()
	
	if unlocked:
		unlock_theme()
	
		if ManagerController.selected_theme == theme_data.theme:
			select_theme()
		else:
			unselect_theme()
	else:
		lock_theme()
	
	if unlock_panel:
		unlock_panel.unlocked.connect(_on_theme_unlocked)


#===================================================================================================
# Signals
#===================================================================================================
func _on_unlock_button_pressed() -> void:
	pass
	#check_if_theme_can_be_unlocked()


func _on_select_theme_button_pressed() -> void:
	pass
	#select_theme_and_unselect_others()


func _on_main_button_pressed() -> void:
	if unlocked:
		select_theme_and_unselect_others()
	else:
		check_if_theme_can_be_unlocked()


func _on_theme_unlocked(theme: ManagerController.Themes) -> void:
	print("Signal callback")

	if theme == theme_data.theme:
		unlocked = true
		unlock_theme()
		select_theme_and_unselect_others()

#===================================================================================================
# Theme Selection
#===================================================================================================
func select_theme_and_unselect_others() -> void:
	print("1")

	if unlocked:
		print("2")

		select_theme()

		var other_selectors: Array[Node] = get_tree().get_nodes_in_group("ThemeSelectors")

		for node in other_selectors:
			if node != self:
				node.unselect_theme()


func select_theme() -> void:
	print("3")

	if unlocked:
		print("4")

		ManagerController.change_theme(theme_data.theme)

		selected = true
		#background.modulate = Color(1, 1, 1, 0.44)
		modulate = Color(0.5, 0.5, 1, 1)

		print(str(ManagerController.selected_theme) + " Theme")


func unselect_theme() -> void:
	if unlocked:
		selected = false
		#background.modulate = Color(0, 0, 0, 0.44)
		modulate = Color(1, 1, 1, 1)

#===================================================================================================
# Lock / Unlock Visuals
#===================================================================================================
func lock_theme() -> void:
	select_theme_button.visible = false
	unlock_button.visible = true
	#background.modulate = Color(0, 0, 0, 1)
	modulate = Color(0.35, 0.35, 0.35, 1)


func unlock_theme() -> void:
	select_theme_button.visible = true
	unlock_button.visible = false

#===================================================================================================
# Unlock Logic
#===================================================================================================
func check_if_theme_can_be_unlocked() -> void:
	#if value >= ManagerController.game_data.total_points:
	show_unlock_panel()


func show_unlock_panel() -> void:
	unlock_panel.set_unlock_data(self, theme_data.theme, theme_data.unlock_price)
	unlock_panel.visible = true


func check_if_theme_is_unlocked() -> void:
	var index_found: int = ManagerController.game_data.themes_unlocked.find(theme_data.theme)

	if index_found == -1:
		unlocked = false
