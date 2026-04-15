class_name Trail
extends Line2D

#@onready var curve := Curve2D.new()
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	curve.add_point(get_parent().position)
#	if curve.get_baked_points().size():
#		curve.remove_point(0)
#	points = curve.get_baked_points()
#
#func stop() -> void:
#	set_process(false)
#	var tw := get_tree().create_tween()
#	tw.tween_property(self, "modulate:a", 0.0, 3.0)
#	await tw.finished
#	queue_free()
#
#static func create() -> Trail:
#	var scn = preload("res://Scenes/Prefabs/Player/Trail.tscn")
#	return scn.instantiate() 

var queue : Array
@export var MAX_LENGTH : int
@export var mouse_position : bool = false

func _process(delta):
	var pos = _get_position()
	
	queue.push_front(pos)
	
	if queue.size() > MAX_LENGTH:
		queue.pop_back()
	
	clear_points()
	
	for point in queue:
		add_point(point)

func _get_position():
	if mouse_position:
		return get_global_mouse_position()
	else:
		return get_parent().position
