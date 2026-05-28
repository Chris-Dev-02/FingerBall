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
