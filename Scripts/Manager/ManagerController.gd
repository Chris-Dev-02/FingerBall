extends Node


#===================================================================================================
# Signals
#===================================================================================================
signal inform_game_is_over()
signal theme_has_changed()


#===================================================================================================
# Variables
#===================================================================================================
enum Themes {
	NONE,
	PINGPONG,
	FOOTBALL,
	TENNIS,
	BOWLING,
	POOL,
	BASEBALL,
	BASKETBALL,
	PICKLEBALL,
	VOLEIBALL,
	AMERICANFOOTBALL,
	RUGBYBALL,
	MARBLE,
	HOCKEYBALL,
	BALLON,
	BEACHBALL
}
var difficultyLevelName = [
	"I'm too young to die", "Hey, not too rough", 
	"Hurt me", 
	"Ultra-Violance", 
	"Nightmare", 
	"Kick in the balls"]
var themesUnlocked = [Themes.NONE]#[Themes.NONE]
var cellphoneVersion: bool = true
@onready var game = Game.new()
#Game flow
var isGameFinished: bool = false
#General
var totalPoints: int = 100
#Individual Game variables
var difficulty: int = 0
var timeCounter: int = 0
var currentBallCounter: int = 0
var totalBallCounter: int = 0
var pointsCounter: int = 0
#Settings
var themeSelected: Themes = Themes.NONE

@onready var gameplay_scene_pc = preload("res://Scenes/Levels/PC/PlayableField(PC).tscn")
@onready var gameplay_scene_mobile = preload("res://Scenes/Levels/Movile/PlayableField(Movile).tscn")
@onready var main_menu_scene_pc = preload("res://Scenes/Levels/PC/MainMenuLevel(PC).tscn")
@onready var main_menu_scene_mobile = preload("res://Scenes/Levels/Movile/MainMenuLevel(Movile).tscn")


#===================================================================================================
# Functions
#===================================================================================================
func _ready():
	load_game()
	#set_resolution()


func go_to_level(levelName: String):
	get_tree().change_scene_to_file(levelName)



func go_to_gameplay_level():
	set_game_variables_to_deffault()
	if cellphoneVersion:
		get_tree().change_scene_to_packed(gameplay_scene_mobile)
	else:
		get_tree().change_scene_to_packed(gameplay_scene_pc)


func go_back_to_main_menu_level():
	if cellphoneVersion:
		get_tree().change_scene_to_packed(main_menu_scene_mobile)
	else:
		get_tree().change_scene_to_packed(main_menu_scene_pc)


func reload_game_level():
	set_game_variables_to_deffault()
	get_tree().reload_current_scene()


func set_game_variables_to_deffault():
	isGameFinished = false
	timeCounter = 0
	currentBallCounter = 0
	pointsCounter = 0


func game_over():
	isGameFinished = true
	inform_game_is_over.emit()
	game.pointsAvailable = pointsCounter
	game.themesUnlocked = themesUnlocked
	#game.themesUnlocked = themesUnlocked

func save_game():
	ResourceSaver.save(game, "Game.tres")


func load_game():
	game = ResourceLoader.load("Game.tres")


func set_resolution():
	if cellphoneVersion:
		ProjectSettings.set("display/window/size/viewport_width", 720)
		ProjectSettings.set("display/window/size/viewport_height", 1280)
		#get_viewport().size = Vector2(720, 1280)
		DisplayServer.window_set_size(Vector2i(360, 640))
	else:
		ProjectSettings.set("display/window/size/viewport_width", 1280)
		ProjectSettings.set("display/window/size/viewport_height", 720)
		DisplayServer.window_set_size(Vector2i(640, 360))
		#get_viewport().size = Vector2(1280, 720)

func change_theme(new_theme : Themes):
	themeSelected = new_theme
	emit_theme_changed_signal()

func emit_theme_changed_signal():
	theme_has_changed.emit()

