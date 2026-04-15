class_name SelectDifficultyButton
extends Button


@export var localDifficulty: int
@onready var anim_player: AnimationPlayer = get_tree().get_nodes_in_group("AnimationPlayer")[0]#get_parent().get_node("AnimationPlayer")
@export var fade_anim : String = "main_menu_fade_out"


func _ready():
	text = ManagerController.difficultyLevelName[localDifficulty]
	# Conectar la señal cuando termina una animación
	if anim_player:
		anim_player.animation_finished.connect(_on_animation_finished)



func _on_pressed():
	#print("Pressed at", Time.get_ticks_msec())
	#print("PlayerHasSelectDifficulty")
	#ManagerController.difficulty = localDifficulty
	#ManagerController.go_to_gameplay_level()
	
	ManagerController.difficulty = localDifficulty
	anim_player.play(fade_anim)
	# alt
	#await anim_player.animation_finished
	#init_game()


func _on_animation_finished(anim_name: String):
	if anim_name == fade_anim:
		print("Anim's finished")
		init_game()


func init_game():
	print("Pressed at", Time.get_ticks_msec())
	print("PlayerHasSelectDifficulty")
	ManagerController.go_to_gameplay_level()
