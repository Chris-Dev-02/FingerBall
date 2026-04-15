class_name StatsContainer
extends VBoxContainer


@onready var timeCounter = $HBoxContainer/TimeCounterContainer/TimeCounterVar
@onready var ballCounter = $HBoxContainer/BallCounterContainer/BallCounterVar
@onready var pointsCounter = $HBoxContainer/PointsCounterContainer/PointsCounterVar
@onready var difficulty = $DifficultyContainer/DifficultyVar


func _process(_delta):
	show_stats()


func show_stats():
	timeCounter.text = str(ManagerController.timeCounter)
	ballCounter.text = str(ManagerController.currentBallCounter)
	pointsCounter.text = str(ManagerController.pointsCounter)
	difficulty.text = ManagerController.difficultyLevelName[ManagerController.difficulty]
