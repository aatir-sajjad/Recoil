extends Node

var world: Node:
	get:
		return get_node_or_null("/root/Recoil")

var player: Node:
	get:
		return get_node_or_null("/root/Recoil/Player")



func _ready() -> void:
	pass



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
