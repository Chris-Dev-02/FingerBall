class_name Trail
extends Line2D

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
