class_name MainMenuHUD
extends CanvasLayer


@onready var mainMenuScreen = $MainMenu
@onready var selectDifficultyScreen = $SelectDifficulty
@onready var selectTheme = $SelectTheme
@onready var animation_player = $AnimationPlayer


func _ready():
	animation_player.play("main_menu_fade_in")

func set_main_menu_screen_visibility(newVisibility: bool):
	mainMenuScreen.visible = newVisibility


func set_select_difficulty_screen_visibility(newVisibility: bool):
	selectDifficultyScreen.visible = newVisibility


func set_select_theme_screen_visibility(newVisibility: bool):
	selectTheme.visible = newVisibility


func _on_select_difficulty_button_pressed():
	set_main_menu_screen_visibility(false)
	set_select_difficulty_screen_visibility(true)


func _on_select_theme_button_pressed():
	set_main_menu_screen_visibility(false)
	set_select_theme_screen_visibility(true)


func _on_select_difficulty_go_back_button_pressed():
	set_select_difficulty_screen_visibility(false)
	set_main_menu_screen_visibility(true)


func _on_select_theme_go_back_button_pressed():
	set_select_theme_screen_visibility(false)
	set_main_menu_screen_visibility(true)

