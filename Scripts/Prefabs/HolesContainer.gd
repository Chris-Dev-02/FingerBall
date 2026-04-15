class_name HolesContainerManager
extends Node2D


@onready var hole1 = $Hole
@onready var hole2 = $Hole2
@onready var hole3 = $Hole3
@onready var hole4 = $Hole4


func _ready():
	check_what_holes_will_be_activated()

func check_what_holes_will_be_activated():
	match ManagerController.difficulty:
		0:
			hole1.activate_hole()
			hole2.activate_hole()
			hole3.activate_hole()
			hole4.activate_hole()
		1:
			hole1.queue_free()
			hole2.activate_hole()
			hole3.activate_hole()
			hole4.activate_hole()
		2:
			hole1.queue_free()
			hole2.queue_free()
			hole3.activate_hole()
			hole4.activate_hole()
		3:
			hole1.queue_free()
			hole2.queue_free()
			hole3.queue_free()
			hole4.activate_hole()
		4:
			hole1.queue_free()
			hole2.queue_free()
			hole3.queue_free()
			hole4.activate_hole()
