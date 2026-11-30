extends CharacterBody2D

@export var speed: int = 400
var target_position: Vector2 = Vector2.ZERO
var despawn_time: int = 1

func _ready() -> void:
	despawn()

func _physics_process(_delta: float) -> void:
	if target_position != Vector2.ZERO:
		rotation = target_position.angle()
		velocity = target_position * speed
	move_and_slide()

func despawn() -> void:
	await get_tree().create_timer(despawn_time).timeout
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if "hit" in body:
		body.hit()
	queue_free()
