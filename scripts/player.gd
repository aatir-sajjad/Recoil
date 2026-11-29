
extends CharacterBody2D

const bullet = preload("res://scenes/bullet.tscn")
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
var w1_reload_time: float = 0.8
var w2_reload_time: float = 1.4
var reload_timer: float = 0.0
var is_reloading: bool = false



func _ready() -> void:
	gun_sprite.play("W1")

func _physics_process(_delta: float) -> void:
	var raw_dir = get_local_mouse_position().normalized()
	adjust_dir = Vector2i(round(raw_dir.x) ,round(raw_dir.y))
	direction = Input.get_vector("Left", "Right", "Up", "Down")
	shoot(_delta)
	update_marker()
	aim_gun()
	switch()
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

func shoot(_delta: float) -> void:
	if is_switching or is_reloading:
		is_shooting = false
		return

	if Input.is_action_just_pressed("shoot"):
		if gun_name == "W1":
			gun_sprite.play("w1_shoot")
		else:
			gun_sprite.play("w2_shoot")
		is_shooting = true

		var muzzle_pos: Vector2 = $Marker2D/Marker2D2.global_position
		var new_bullet = bullet.instantiate()
		new_bullet.global_position = muzzle_pos
		new_bullet.target_position = (get_global_mouse_position() - $Marker2D/Marker2D2.global_position).normalized()
		new_bullet.rotation = new_bullet.target_position.angle()
		GlobalData.world.add_child(new_bullet)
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
	$Marker2D/AnimatedSprite2D.flip_v = left
	$Marker2D/Marker2D2.position.y = -2.0 if left else 0.0
