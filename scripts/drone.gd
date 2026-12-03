extends CharacterBody2D

var direction: Vector2
var speed := 100
var player: CharacterBody2D
var health := 10
var exploding: bool = false
@onready var explosion: AudioStreamPlayer2D = $explosion

func _on_detection_area_body_entered(player_body: Node2D) -> void:
	if exploding:
		return
	if player_body.name == "Player":
		player = player_body


func _physics_process(_delta: float) -> void:
	if exploding:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	if player:
		var dir = (player.global_position - global_position).normalized()
		velocity = dir * speed
		move_and_slide()


func _on_detection_area_body_exited(_body: Node2D) -> void:
	player = null


func explode() -> void:
	if exploding:
		return
	exploding = true
	explosion.play()
	player = null
	speed = 0
	velocity = Vector2.ZERO

	if has_node("Drone"):
		$Drone.hide()
	if has_node("AnimatedSprite2D"):
		$AnimatedSprite2D.show()
		$AnimatedSprite2D.play("default")
		await $AnimatedSprite2D.animation_finished
		_kill_player_in_blast()

	queue_free()


func _on_collision_area_body_entered(_body: Node2D) -> void:
	explode()


func hit() -> void:
	if exploding:
		return
	health -= 1
	if health <= 0:
		explode()


func _kill_player_in_blast() -> void:
	if not exploding or not has_node("CollisionArea"):
		return
	for body in $CollisionArea.get_overlapping_bodies():
		explode()
		if body.name == "Player" and body.has_method("die"):
			body.die()
