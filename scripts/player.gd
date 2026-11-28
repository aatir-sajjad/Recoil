
extends CharacterBody2D

var current_weapon: String = "W1"
var is_shooting:bool = false
var direction: Vector2 = Vector2.ZERO
var speed: int = 200
@onready var gun_sprite: AnimatedSprite2D = $Marker2D/AnimatedSprite2D
var gun_name: String = "W1"

func _ready() -> void:
	gun_sprite.play("W1")

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = direction * speed
	animation()
	move_and_slide()
	switch()
	shoot()
	

func animation() -> void:
	if direction != Vector2.ZERO:
		if direction.x > 0:
			$AnimatedSprite2D.flip_h = false
			gun_sprite.flip_h = false
			$AnimatedSprite2D.play("Horizontal")
		elif direction.x < 0:
			$AnimatedSprite2D.flip_h = true
			gun_sprite.flip_h = true
			$AnimatedSprite2D.play("Horizontal")
		elif direction.y > 0:
			$AnimatedSprite2D.play("Down")
		else:
			$AnimatedSprite2D.play("Up")
	else:
		$AnimatedSprite2D.play("Idle")

func switch() -> void:
	if Input.is_action_just_pressed("switch_weapon"):
		if gun_name == "W1":
			gun_name = "W2"
		else:
			gun_name = "W1"
		gun_sprite.play("change")
		await gun_sprite.animation_finished
		gun_sprite.play(gun_name)

func shoot() -> void:
	if Input.is_action_just_pressed("shoot"):
		if gun_name == "W1":
			gun_sprite.play("w1_shoot")
		else:
			gun_sprite.play("w2_shoot")
