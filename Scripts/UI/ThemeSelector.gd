#class_name ThemeSelector
#extends Control
#
#
#@export var localTheme: ManagerController.Themes = ManagerController.Themes.NONE
#@export var theme_name : String
#@onready var background = $BackgroundTexture
#@onready var unlockbutton = $MainButton/HBoxContainer/VBoxContainer/Control/UnlockButton
#@onready var selectThemeButton = $MainButton/HBoxContainer/VBoxContainer/Control/SelectThemeButton
#@onready var theme_texture = $MainButton/HBoxContainer/ThemeTexture
#@onready var title = $MainButton/HBoxContainer/VBoxContainer/LabelTitle
#@export var value: int = 0
#var selected: bool = false
#var unlocked: bool = true
### Panel that handles the unlock UI
#@export var unlock_panel: Control
#
#
#func _ready():
#
#	check_if_this_theme_is_already_unlocked()
#	if unlocked == true:
#		unlock_theme()
#		if ManagerController.themeSelected == localTheme:
#			select_theme()
#		else:
#			unselect_theme()
#	else:
#		lock_theme()
#	if ManagerController.cellphoneVersion:
#		pass
#		#$HBoxContainer/VBoxContainer/LabelTitle.font
#		#scale = Vector2(2,2)
#	if unlock_panel:
#		print("")
#		unlock_panel.unlocked.connect(_on_theme_unlocked)
#
#	theme_texture.set_local_theme(localTheme)
#	title.text = theme_name
#
#
#func _on_unlock_button_pressed():
#	pass
#	#check_if_this_theme_can_be_unlocked()
#
#
#func _on_select_theme_button_pressed():
#	pass
#	#select_this_theme_and_unselect_the_rest()
#
#
#func select_this_theme_and_unselect_the_rest():
#	print("1")
#	if unlocked == true:
#		print("2")
#		select_theme()
#		var otherSelectors = get_tree().get_nodes_in_group("ThemeSelectors")
#		for node in otherSelectors:
#			if node != self:
#				node.unselect_theme()
#
#
#func select_theme():
#	print("3")
#	if unlocked == true:
#		print("4")
#		#ManagerController.themeSelected = localTheme
#		ManagerController.change_theme(localTheme)
#		selected = true
#		background.modulate = Color(1,1,1,0.44)
#		print(str(ManagerController.themeSelected) + " Theme")
#
#
#func unselect_theme():
#	if unlocked == true:
#		selected = false
#		background.modulate = Color(0,0,0,0.44)
#
#
#func lock_theme():
#	selectThemeButton.visible = false
#	unlockbutton.visible = true
#	background.modulate = Color(0,0,0,1)
#
#
#func unlock_theme():
#	selectThemeButton.visible = true
#	unlockbutton.visible = false
#
#
#func check_if_this_theme_can_be_unlocked():
#	#if value >= ManagerController.totalPoints:
#		show_unlock_panel()
##		unlocked = true
##		ManagerController.themesUnlocked.push_front(localTheme)
##		ManagerController.totalPoints = ManagerController.totalPoints - value
##		unlock_theme()
##		select_this_theme_and_unselect_the_rest()
#
#
### Displays the unlock panel with relevant data
#func show_unlock_panel() -> void:
#	unlock_panel.set_unlock_data(self, localTheme, value)
#	unlock_panel.visible = true
#
#
#func check_if_this_theme_is_already_unlocked():
#	var indexFound = ManagerController.themesUnlocked.find(localTheme)
#	if indexFound == -1:
#		unlocked = false
#
#func _on_theme_unlocked(theme: ManagerController.Themes) -> void:
#	print("Signal callback")
#	if theme == localTheme:
#		unlocked = true
#		unlock_theme()
#		select_this_theme_and_unselect_the_rest()
#
#
#func _on_main_button_pressed():
#	if unlocked:
#		select_this_theme_and_unselect_the_rest()
#	else:
#		check_if_this_theme_can_be_unlocked()


class_name ThemeSelector
extends Control

#===================================================================================================
# Export
#===================================================================================================
@export var local_theme: ManagerController.Themes = ManagerController.Themes.NONE
@export var theme_name: String
@export var value: int = 0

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
	
	check_if_theme_is_unlocked()

	if unlocked:
		unlock_theme()

		if ManagerController.selected_theme == local_theme:
			select_theme()
		else:
			unselect_theme()
	else:
		lock_theme()

	if unlock_panel:
		unlock_panel.unlocked.connect(_on_theme_unlocked)

	theme_texture.apply_theme(local_theme)
	title.text = theme_name
	label_price.text = str(value)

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

	if theme == local_theme:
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

		ManagerController.change_theme(local_theme)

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
	unlock_panel.set_unlock_data(self, local_theme, value)
	unlock_panel.visible = true


func check_if_theme_is_unlocked() -> void:
	var index_found: int = ManagerController.game_data.themes_unlocked.find(local_theme)

	if index_found == -1:
		unlocked = false
