extends Control

@onready var ui_click: AudioStreamPlayer2D = $ui_click


func _on_start_pressed() -> void:
	if ui_click and ui_click.stream != null:
		ui_click.play()
		await ui_click.finished
		
	get_tree().change_scene_to_file("res://scenes/recoil.tscn")


func _on_main_menu_pressed() -> void:
	if ui_click and ui_click.stream != null:
		ui_click.play()
		await ui_click.finished
		
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
