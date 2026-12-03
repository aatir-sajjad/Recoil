extends Control

@onready var ui_click: AudioStreamPlayer2D = $ui_click
@onready var ui_toggle: AudioStreamPlayer2D = $ui_toggle_on
var CutScene_skip : bool = false

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	ui_click.play()
	if ui_click.stream != null:
		await ui_click.finished
		if CutScene_skip == false:
			get_tree().change_scene_to_file("res://scenes/cutscene.tscn")
		if CutScene_skip == true:
			get_tree().change_scene_to_file("res://scenes/recoil.tscn")



func _on_exit_pressed() -> void:
	ui_click.play()
	if ui_click.stream != null:
		await ui_click.finished
	get_tree().quit()


func _on_check_button_toggled(_toggled_on: bool) -> void:
	ui_toggle.play()
	CutScene_skip = true
