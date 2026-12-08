extends Control

@onready var ui_click: AudioStreamPlayer2D = $ui_click
@onready var ui_toggle: AudioStreamPlayer2D = $ui_toggle_on

var CutScene_skip: bool = false


func _on_start_pressed() -> void:
	if ui_click and ui_click.stream != null:
		ui_click.play()
		await ui_click.finished

	if CutScene_skip:
		get_tree().change_scene_to_file("res://scenes/recoil.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/cutscene.tscn")


func _on_exit_pressed() -> void:
	if ui_click and ui_click.stream != null:
		ui_click.play()
		await ui_click.finished

	get_tree().quit()


func _on_check_button_toggled(toggled_on: bool) -> void:
	CutScene_skip = toggled_on
	if ui_toggle and ui_toggle.stream != null:
		ui_toggle.play()
