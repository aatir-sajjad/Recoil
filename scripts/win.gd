extends Control

@onready var ui_click: AudioStreamPlayer2D = $ui_click
@onready var ui_toggle: AudioStreamPlayer2D = $ui_toggle_on



func _on_start_pressed() -> void:
	if ui_click and ui_click.stream != null:
		ui_click.play()
		
	get_tree().change_scene_to_file("res://scenes/recoil.tscn")


func _on_exit_pressed() -> void:
	if ui_click and ui_click.stream != null:
		ui_click.play()
		await ui_click.finished

	get_tree().quit()
