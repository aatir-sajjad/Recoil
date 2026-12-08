extends Node
@onready var ui_click: AudioStreamPlayer2D = $ui_click


func _ready() -> void:
	pass 
func _on_start_pressed() -> void:
	ui_click.play()
	if ui_click.stream != null:
		await ui_click.finished
		get_tree().change_scene_to_file("res://scenes/recoil.tscn")


func _process(_delta: float) -> void:
	pass
func _on_exit_pressed() -> void:
	ui_click.play()
	if ui_click.stream != null:
		await ui_click.finished

	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
