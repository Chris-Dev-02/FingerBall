class_name HolesContainerController
extends Node2D

#===================================================================================================
# Nodes
#===================================================================================================
@onready var holes: Array[Hole] = [
	$Hole,
	$Hole2,
	$Hole3,
	$Hole4
]

#===================================================================================================
# Lifecycle
#===================================================================================================
func _ready() -> void:
	_configure_holes_by_difficulty()

#===================================================================================================
# Configuration
#===================================================================================================
func _configure_holes_by_difficulty() -> void:
	var difficulty: int = ManagerController.difficulty

	for i in range(holes.size()):
		if i < difficulty:
			holes[i].queue_free()
		else:
			holes[i].activate()
