#class_name BallPlayer
#extends Node2D
#
#
#var newDeltaX
#var newDeltaY
#var deltaX
#var deltaY
#var touchPos = Vector2()
#var areaEnt = false
#
#var current_trail : Trail
#
##func _process(_delta):
##	if Input.is_action_just_pressed("click"):
##		print("Click detected:", Time.get_ticks_msec())
#
#func _input(event):
#	if areaEnt == true and ManagerController.isGameFinished == false:
#		if event is InputEventScreenTouch and event.is_pressed():
#			touchPos = event.get_position()
#			deltaX = touchPos.x - position.x
#			deltaY = touchPos.y - position.y
#		elif event is InputEventScreenDrag:
#			touchPos = event.get_position()
#			newDeltaX = touchPos.x - deltaX
#			newDeltaY = touchPos.y - deltaY
#			set_position(Vector2(newDeltaX, newDeltaY))
#			#make_trail()
#
#
#func _on_touch_screen_button_pressed():
#	areaEnt = true
#
#
#func _on_touch_screen_button_released():
#	areaEnt = false
#
#
#func _on_visible_on_screen_enabler_2d_screen_exited():
#	queue_free()
#
##func make_trail() -> void:
##	if current_trail:
##		current_trail.stop()
##	current_trail = Trail.create()
##	add_child(current_trail)
##	print("Trial")


class_name PlayerInputController
extends Node2D

#===================================================================================================
# Variables
#===================================================================================================
var drag_offset: Vector2 = Vector2.ZERO
var touch_position: Vector2 = Vector2.ZERO
var is_touch_active: bool = false

var current_trail: Trail

#===================================================================================================
# Input
#===================================================================================================
func _input(event: InputEvent) -> void:
	if not is_touch_active or ManagerController.is_game_finished:
		return
	
	if event is InputEventScreenTouch and event.is_pressed():
		_handle_touch_start(event)
	
	elif event is InputEventScreenDrag:
		_handle_drag(event)


func _handle_touch_start(event: InputEventScreenTouch) -> void:
	touch_position = event.position
	drag_offset = touch_position - position


func _handle_drag(event: InputEventScreenDrag) -> void:
	touch_position = event.position
	var new_position: Vector2 = touch_position - drag_offset
	position = new_position
	#_make_trail()

#===================================================================================================
# Signals (UI / Area)
#===================================================================================================
func _on_touch_screen_button_pressed() -> void:
	is_touch_active = true


func _on_touch_screen_button_released() -> void:
	is_touch_active = false


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()

#===================================================================================================
# Optional (Trail)
#===================================================================================================
#func _make_trail() -> void:
#	if current_trail:
#		current_trail.stop()
#
#	current_trail = Trail.create()
#	add_child(current_trail)
