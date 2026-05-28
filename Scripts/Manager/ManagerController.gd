#extends Node
#
#
##===================================================================================================
## Signals
##===================================================================================================
#signal inform_game_is_over()
#signal theme_has_changed()
#
#
##===================================================================================================
## Variables
##===================================================================================================
#enum Themes {
#	NONE,
#	PINGPONG,
#	FOOTBALL,
#	TENNIS,
#	BOWLING,
#	POOL,
#	BASEBALL,
#	BASKETBALL,
#	PICKLEBALL,
#	VOLEIBALL,
#	AMERICANFOOTBALL,
#	RUGBYBALL,
#	MARBLE,
#	HOCKEYBALL,
#	BALLON,
#	BEACHBALL
#}
#var difficultyLevelName = [
#	"I'm too young to die", "Hey, not too rough", 
#	"Hurt me", 
#	"Ultra-Violance", 
#	"Nightmare", 
#	"Kick in the balls"]
#var themesUnlocked = [Themes.NONE]#[Themes.NONE]
#var cellphoneVersion: bool = true
#@onready var game = Game.new()
##Game flow
#var isGameFinished: bool = false
##General
#var totalPoints: int = 100
##Individual Game variables
#var difficulty: int = 0
#var timeCounter: int = 0
#var currentBallCounter: int = 0
#var totalBallCounter: int = 0
#var pointsCounter: int = 0
##Settings
#var themeSelected: Themes = Themes.NONE
#
#@onready var gameplay_scene_pc = preload("res://Scenes/Levels/PC/PlayableField(PC).tscn")
#@onready var gameplay_scene_mobile = preload("res://Scenes/Levels/Movile/PlayableField(Movile).tscn")
#@onready var main_menu_scene_pc = preload("res://Scenes/Levels/PC/MainMenuLevel(PC).tscn")
#@onready var main_menu_scene_mobile = preload("res://Scenes/Levels/Movile/MainMenuLevel(Movile).tscn")
#
#
##===================================================================================================
## Functions
##===================================================================================================
#func _ready():
#	load_game()
#	#set_resolution()
#
#
#func go_to_level(levelName: String):
#	get_tree().change_scene_to_file(levelName)
#
#
#
#func go_to_gameplay_level():
#	set_game_variables_to_deffault()
#	if cellphoneVersion:
#		get_tree().change_scene_to_packed(gameplay_scene_mobile)
#	else:
#		get_tree().change_scene_to_packed(gameplay_scene_pc)
#
#
#func go_back_to_main_menu_level():
#	if cellphoneVersion:
#		get_tree().change_scene_to_packed(main_menu_scene_mobile)
#	else:
#		get_tree().change_scene_to_packed(main_menu_scene_pc)
#
#
#func reload_game_level():
#	set_game_variables_to_deffault()
#	get_tree().reload_current_scene()
#
#
#func set_game_variables_to_deffault():
#	isGameFinished = false
#	timeCounter = 0
#	currentBallCounter = 0
#	pointsCounter = 0
#
#
#func game_over():
#	isGameFinished = true
#	inform_game_is_over.emit()
#	game.pointsAvailable = pointsCounter
#	game.themesUnlocked = themesUnlocked
#	#game.themesUnlocked = themesUnlocked
#
#func save_game():
#	ResourceSaver.save(game, "Game.tres")
#
#
#func load_game():
#	game = ResourceLoader.load("Game.tres")
#
#
#func set_resolution():
#	if cellphoneVersion:
#		ProjectSettings.set("display/window/size/viewport_width", 720)
#		ProjectSettings.set("display/window/size/viewport_height", 1280)
#		#get_viewport().size = Vector2(720, 1280)
#		DisplayServer.window_set_size(Vector2i(360, 640))
#	else:
#		ProjectSettings.set("display/window/size/viewport_width", 1280)
#		ProjectSettings.set("display/window/size/viewport_height", 720)
#		DisplayServer.window_set_size(Vector2i(640, 360))
#		#get_viewport().size = Vector2(1280, 720)
#
#func change_theme(new_theme : Themes):
#	themeSelected = new_theme
#	emit_theme_changed_signal()
#
#func emit_theme_changed_signal():
#	theme_has_changed.emit()
#


extends Node

#===================================================================================================
# Signals
#===================================================================================================
signal game_over_emitted
signal theme_changed(new_theme: Themes)

#===================================================================================================
# Enums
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

# ORder
# None
# Marble
# Tennis
# Ping Pong
# Pickle ball
# Voley ball
# Base ball
# BAsketball
# Hockey ball
# Rugby ball
# American football
# Bowling
# Pool
# Ballon
# Beach ball
# Football

#===================================================================================================
# Constants
#===================================================================================================
#const SAVE_PATH: String = "res://Game.tres"
const SAVE_PATH: String = "user://game_data.tres"

const DIFFICULTY_NAMES: Array[String] = [
	"I'm too young to die",
	"Hey, not too rough",
	"Hurt me",
	"Ultra-Violence",
	"Nightmare",
	"Kick in the balls"
]

#===================================================================================================
# Export / Config
#===================================================================================================
@export var is_mobile: bool = true

#===================================================================================================
# Scenes
#===================================================================================================
@onready var gameplay_scene_pc: PackedScene = preload("res://Scenes/Levels/PC/PlayableField(PC).tscn")
@onready var gameplay_scene_mobile: PackedScene = preload("res://Scenes/Levels/Movile/PlayableField(Movile).tscn")
@onready var main_menu_scene_pc: PackedScene = preload("res://Scenes/Levels/PC/MainMenuLevel(PC).tscn")
@onready var main_menu_scene_mobile: PackedScene = preload("res://Scenes/Levels/Movile/MainMenuLevel(Movile).tscn")

#===================================================================================================
# Persistent Data (Meta Progression)
#===================================================================================================
var game_data: Game

#===================================================================================================
# Current Run Data (Partida actual)
#===================================================================================================
var is_game_finished: bool = false
var difficulty: int = 0
var time_survived: int = 0
var current_obstacle_count: int = 0
var total_obstacles_spawned: int = 0
var points_earned: int = 0

#===================================================================================================
# Settings
#===================================================================================================
var selected_theme: Themes = Themes.NONE

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	load_game()
	change_theme(game_data.selected_theme)

#===================================================================================================
# Scene Navigation
#===================================================================================================
func go_to_level(level_path: String) -> void:
	get_tree().change_scene_to_file(level_path)


func go_to_gameplay_level() -> void:
	reset_run_data()

	var scene: PackedScene = gameplay_scene_mobile if is_mobile else gameplay_scene_pc
	get_tree().change_scene_to_packed(scene)


func go_to_main_menu() -> void:
	var scene: PackedScene = main_menu_scene_mobile if is_mobile else main_menu_scene_pc
	get_tree().change_scene_to_packed(scene)


func reload_game_level() -> void:
	reset_run_data()
	get_tree().reload_current_scene()

#===================================================================================================
# Run Management
#===================================================================================================
func reset_run_data() -> void:
	is_game_finished = false
	time_survived = 0
	current_obstacle_count = 0
	points_earned = 0


func game_over() -> void:
	is_game_finished = true

	# Guardar datos de esta partida en el progreso global
	game_data.add_run(
		points_earned,
		time_survived,
		current_obstacle_count
	)

	save_game()

	game_over_emitted.emit()

#===================================================================================================
# Persistence
#===================================================================================================
func save_game() -> void:
	ResourceSaver.save(game_data, SAVE_PATH)
	
	print("Saving: " + str(game_data.total_points))
	print("Saving: " + str(game_data.themes_unlocked))


func load_game() -> void:
	if ResourceLoader.exists(SAVE_PATH):
		game_data = ResourceLoader.load(SAVE_PATH) as Game
	else:
		game_data = Game.new()
		save_game()
	
	print("Loading: " + str(game_data.total_points))
	print("Loading: " + str(game_data.themes_unlocked))


func unlock_theme(theme: Themes) -> void:
	game_data.unlock_theme(theme)
	save_game()

#===================================================================================================
# Settings
#===================================================================================================
func change_theme(new_theme: Themes) -> void:
	selected_theme = new_theme
	game_data.selected_theme = new_theme
	theme_changed.emit(new_theme)
	save_game()
