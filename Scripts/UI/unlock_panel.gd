#extends Control
#class_name UnlockPanel
#
#signal unlocked(theme: ManagerController.Themes)
#
### Theme to unlock
#var local_theme: ManagerController.Themes
#
### Reference to the theme selector requesting unlock
#var unlock_theme_selector: ThemeSelector
#
### Cost of unlocking the theme
#var unlock_price: int
#
## === UI Nodes ===
#
#@onready var unlock_panel: Control = $MainUnlockPanel
#@onready var unlock_error_panel: Control = $UnlockErrorPanel
#@onready var unlock_successful_panel: Control = $UnlockSuccessfulPanel
##@onready var sprite_theme: TextureRect = $UnlockPanel/SkinTexture
#@onready var main_panel_label: Label = $MainUnlockPanel/Label
#
#
## Called when the node enters the scene tree for the first time.
#func _ready():
#	pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
#
## === Public Methods ===
#
### Called by ThemeSelector to configure unlock UI with proper data
#func set_unlock_data(theme_selector: ThemeSelector, external_theme: ManagerController.Themes, theme_cost: int) -> void:
#	show_main_panel()
#
#	local_theme = external_theme
#	unlock_theme_selector = theme_selector
#	unlock_price = theme_cost
#
#	update_cost_label()
#	#sprite_theme.set_local_theme(local_theme)
#	#sprite_theme.select_texture_fragment()
#
## === UI Logic ===
#
### Replaces placeholder in label with actual cost
#func update_cost_label() -> void:
#	main_panel_label.text = main_panel_label.text.replace("{amount}", str(unlock_price))
#
### Restores label to placeholder format
#func reset_cost_label_placeholder() -> void:
#	main_panel_label.text = main_panel_label.text.replace(str(unlock_price), "{amount}")
#
### Shows main unlock panel
#func show_main_panel() -> void:
#	unlock_successful_panel.visible = false
#	unlock_error_panel.visible = false
#	unlock_panel.visible = true
#
### Shows error panel (not enough points)
#func show_error_panel() -> void:
#	unlock_panel.visible = false
#	unlock_successful_panel.visible = false
#	unlock_error_panel.visible = true
#
### Shows confirmation panel (theme unlocked)
#func show_successful_panel() -> void:
#	unlock_panel.visible = false
#	unlock_error_panel.visible = false
#	unlock_successful_panel.visible = true
#
### Makes the entire node visible
#func show_panel() -> void:
#	visible = true
#
### Hides the entire node
#func hide_panel() -> void:
#	visible = false
#
#
#func _on_button_accept_unlock_pressed():
#	if ManagerController.totalPoints >= unlock_price:
#		print(str(ManagerController.totalPoints))
#		print("Total enoegh")
#		# Guardar desbloqueo
#		ManagerController.themesUnlocked.push_front(local_theme)
#		ManagerController.totalPoints -= unlock_price
#
#		show_successful_panel()
#		unlocked.emit(local_theme)
#	else:
#		print("Not enoeght")
#		print(str(ManagerController.totalPoints))
#		show_error_panel()
#	#ManagerController.sound_manager.play_click()
#
#
#func _on_button_close_pressed():
#	#ManagerController.sound_manager.play_click()
#	hide_panel()
#	reset_cost_label_placeholder()
#
#


extends Control
class_name UnlockPanel

#===================================================================================================
# Signals
#===================================================================================================
signal unlocked(theme: ManagerController.Themes)

#===================================================================================================
# Runtime Data
#===================================================================================================

## Theme to unlock
var local_theme: ManagerController.Themes

## Reference to the theme selector requesting unlock
var unlock_theme_selector: ThemeSelector

## Cost of unlocking the theme
var unlock_price: int

#===================================================================================================
# UI Nodes
#===================================================================================================
@onready var unlock_panel: Control = $MainUnlockPanel
@onready var unlock_error_panel: Control = $UnlockErrorPanel
@onready var unlock_successful_panel: Control = $UnlockSuccessfulPanel
@onready var main_panel_label: Label = $MainUnlockPanel/Label
@export var hud : CanvasLayer

#===================================================================================================
# Public Methods
#===================================================================================================

## Called by ThemeSelector to configure unlock UI with proper data
func set_unlock_data(
	theme_selector: ThemeSelector,
	external_theme: ManagerController.Themes,
	theme_cost: int
) -> void:
	show_main_panel()
	
	local_theme = external_theme
	unlock_theme_selector = theme_selector
	unlock_price = theme_cost
	
	
	update_cost_label()

#===================================================================================================
# UI Logic
#===================================================================================================

## Replaces placeholder in label with actual cost
func update_cost_label() -> void:
	main_panel_label.text = main_panel_label.text.replace(
		"{amount}",
		str(unlock_price)
	)

## Restores label to placeholder format
func reset_cost_label_placeholder() -> void:
	main_panel_label.text = main_panel_label.text.replace(
		str(unlock_price),
		"{amount}"
	)

## Shows main unlock panel
func show_main_panel() -> void:
	unlock_successful_panel.visible = false
	unlock_error_panel.visible = false
	unlock_panel.visible = true

## Shows error panel (not enough points)
func show_error_panel() -> void:
	unlock_panel.visible = false
	unlock_successful_panel.visible = false
	unlock_error_panel.visible = true

## Shows confirmation panel (theme unlocked)
func show_successful_panel() -> void:
	unlock_panel.visible = false
	unlock_error_panel.visible = false
	unlock_successful_panel.visible = true

## Makes the entire node visible
func show_panel() -> void:
	visible = true

## Hides the entire node
func hide_panel() -> void:
	visible = false

#===================================================================================================
# Signals
#===================================================================================================
func _on_button_accept_unlock_pressed() -> void:
	if ManagerController.game_data.total_points >= unlock_price:
		print(str(ManagerController.game_data.total_points))
		print("Total enough")
		
		# Save unlock
		ManagerController.game_data.themes_unlocked.push_front(local_theme)
		ManagerController.game_data.total_points -= unlock_price
		
		ManagerController.save_game()
		
		show_successful_panel()
		
		hud.set_coin_amount_label()
		unlocked.emit(local_theme)
	else:
		print("Not enough")
		print(str(ManagerController.game_data.total_points))
		
		show_error_panel()
		
	#ManagerController.sound_manager.play_click()


func _on_button_close_pressed() -> void:
	#ManagerController.sound_manager.play_click()

	hide_panel()

	reset_cost_label_placeholder()
