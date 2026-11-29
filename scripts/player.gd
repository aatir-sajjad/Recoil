
extends CharacterBody2D

var recoil_power: float = 40000.00
var ak_ramp: float = 15000.00
var is_shooting:bool = false
var is_switching:bool = false
var direction: Vector2 = Vector2.ZERO
var speed: int = 200
@onready var gun_sprite: AnimatedSprite2D = $Marker2D/AnimatedSprite2D
var gun_name: String = "W1"
var face: String = "right"
var adjust_dir: Vector2i = Vector2i.ZERO



func _ready() -> void:
	gun_sprite.play("W1")

func _physics_process(_delta: float) -> void:
	var raw_dir = get_local_mouse_position().normalized()
	adjust_dir = Vector2i(round(raw_dir.x) ,round(raw_dir.y))
	direction = Input.get_vector("Left", "Right", "Up", "Down")
	update_marker()
	aim_gun()
	switch()
	shoot()
	velocity = direction * speed
	recoil(_delta)
	move_and_slide()
	animation()

func animation() -> void:
	if direction != Vector2.ZERO:
		if direction.x > 0:
			$Marker2D.z_index = 1
			face = "right"
			$AnimatedSprite2D.play("Horizontal")
		elif direction.x < 0:
			$Marker2D.z_index = 1
			face = "left"
			$AnimatedSprite2D.play("Horizontal")
		elif direction.y > 0:
			$AnimatedSprite2D.play("Down")
		else:
			$AnimatedSprite2D.play("Up")
	else:
		$AnimatedSprite2D.play("Idle")
	

func switch() -> void:
	if Input.is_action_just_pressed("switch_weapon") and is_switching == false:
		gun_name = "W2" if gun_name == "W1" else "W1" 
		is_switching = true
		gun_sprite.play("change")
		await gun_sprite.animation_finished
		gun_sprite.play(gun_name)
		is_switching = false

func shoot() -> void:
	if Input.is_action_pressed("shoot"):
		if gun_sprite.animation == "change":
			await gun_sprite.animation_finished
		elif gun_name == "W1":
				gun_sprite.play("w1_shoot")
		else:
				gun_sprite.play("w2_shoot")
		is_shooting = true
	else:
		is_shooting = false

func recoil(_delta):
	if is_shooting == true and gun_name == ("W1"):
		velocity += ((-adjust_dir) * ak_ramp) * (_delta * 1)
	if is_shooting == true and gun_name == ("W2"):
		velocity += ((-adjust_dir) * recoil_power) * (_delta * 1)
		return
		

func update_marker():
	$Marker.position = get_local_mouse_position().normalized() * 40
	
func aim_gun() -> void:
	var dir: Vector2 = get_local_mouse_position().normalized()
	if dir.length() < 0.001:
		return

	$Marker2D.rotation = dir.angle()

	var left: bool = dir.x < 0.0
	$AnimatedSprite2D.flip_h = left
	$Marker2D/AnimatedSprite2D.flip_v = left



	
	$Marker2D.position = dir * 0
	$Marker2D.rotation = dir.angle()
