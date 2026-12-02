extends Node2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_skip_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/recoil.tscn")


func _on_button_pressed() -> void:
	$AnimationPlayer.play()


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://scenes/recoil.tscn")
