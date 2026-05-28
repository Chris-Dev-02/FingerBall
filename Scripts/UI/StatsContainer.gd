class_name StatsContainer
extends VBoxContainer

#===================================================================================================
# Nodes
#===================================================================================================
@onready var time_label: Label = $HBoxContainer/TimeCounterContainer/TimeCounterVar
@onready var obstacle_label: Label = $HBoxContainer/BallCounterContainer/BallCounterVar
@onready var points_label: Label = $HBoxContainer/PointsCounterContainer/PointsCounterVar
@onready var difficulty_label: Label = $DifficultyContainer/DifficultyVar

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	_update_all()
	ManagerController.game_over_emitted.connect(_on_game_over)

#===================================================================================================
# Update Methods
#===================================================================================================
func _update_all() -> void:
	time_label.text = str(ManagerController.time_survived)
	obstacle_label.text = str(ManagerController.current_obstacle_count)
	points_label.text = str(ManagerController.points_earned)
	difficulty_label.text = ManagerController.DIFFICULTY_NAMES[ManagerController.difficulty]

#===================================================================================================
# Game Events
#===================================================================================================
func _on_game_over() -> void:
	_update_all()
