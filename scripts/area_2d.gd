extends Area2D

@export var win_scene_path: String = "res://scenes/win.tscn"


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		call_deferred("_open_win_screen")

func _open_win_screen() -> void:
	get_tree().change_scene_to_file(win_scene_path)
