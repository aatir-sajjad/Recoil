extends Node
@onready var ui_click: AudioStreamPlayer2D = $ui_click

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func _on_start_pressed() -> void:
	ui_click.play()
	if ui_click.stream != null:
		await ui_click.finished
		get_tree().change_scene_to_file("res://scenes/recoil.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
func _on_exit_pressed() -> void:
	ui_click.play()
	if ui_click.stream != null:
		await ui_click.finished
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
