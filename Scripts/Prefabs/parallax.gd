class_name Parallax extends ParallaxBackground

@export var speed : int = 100

func _ready():
	if ManagerController.themeSelected != ManagerController.Themes.BALLON:
		visible = false
		print("This element is not visible when the theme selected is not ballon")
		return
	print("This element is visible when the theme selected is ballon")

func _physics_process(delta):
	scroll_base_offset += Vector2(-1, 0) * speed * delta
