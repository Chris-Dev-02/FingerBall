#class_name MainMenuHUD
#extends CanvasLayer
#
#
#@onready var mainMenuScreen = $MainMenu
#@onready var selectDifficultyScreen = $SelectDifficulty
#@onready var selectTheme = $SelectTheme
#@onready var animation_player = $AnimationPlayer
#
#
#func _ready():
#	animation_player.play("main_menu_fade_in")
#
#func set_main_menu_screen_visibility(newVisibility: bool):
#	mainMenuScreen.visible = newVisibility
#
#
#func set_select_difficulty_screen_visibility(newVisibility: bool):
#	selectDifficultyScreen.visible = newVisibility
#
#
#func set_select_theme_screen_visibility(newVisibility: bool):
#	selectTheme.visible = newVisibility
#
#
#func _on_select_difficulty_button_pressed():
#	set_main_menu_screen_visibility(false)
#	set_select_difficulty_screen_visibility(true)
#
#
#func _on_select_theme_button_pressed():
#	set_main_menu_screen_visibility(false)
#	set_select_theme_screen_visibility(true)
#
#
#func _on_select_difficulty_go_back_button_pressed():
#	set_select_difficulty_screen_visibility(false)
#	set_main_menu_screen_visibility(true)
#
#
#func _on_select_theme_go_back_button_pressed():
#	set_select_theme_screen_visibility(false)
#	set_main_menu_screen_visibility(true)
#


class_name MainMenuHUD
extends CanvasLayer

#===================================================================================================
# Nodes
#===================================================================================================
@onready var main_menu_screen: Control = $MainMenu
@onready var difficulty_screen: Control = $SelectDifficulty
@onready var theme_screen: Control = $SelectTheme
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var coin_amount_label: Label = $SelectTheme/HBoxContainer/Label2

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	animation_player.play("main_menu_fade_in")
	set_coin_amount_label()

#===================================================================================================
# Screen Management
#===================================================================================================
func _show_only(target: Control) -> void:
	main_menu_screen.visible = false
	difficulty_screen.visible = false
	theme_screen.visible = false
	
	if target:
		target.visible = true

func set_coin_amount_label():
	print("Coin amount" + str(ManagerController.game_data.total_points))
	coin_amount_label.text = str(ManagerController.game_data.total_points)


#===================================================================================================
# UI Actions
#===================================================================================================
func _on_select_difficulty_button_pressed() -> void:
	_show_only(difficulty_screen)


func _on_select_theme_button_pressed() -> void:
	_show_only(theme_screen)


func _on_select_difficulty_go_back_button_pressed() -> void:
	_show_only(main_menu_screen)


func _on_select_theme_go_back_button_pressed() -> void:
	_show_only(main_menu_screen)
