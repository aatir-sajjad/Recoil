
extends CharacterBody2D

var direction: Vector2 = Vector2.ZERO
var speed: int = 200

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = direction * speed
	animation()
	move_and_slide()

func animation() -> void:
	if direction != Vector2.ZERO:
		if direction.x > 0:
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play("Horizontal")
		elif direction.x < 0:
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play("Horizontal")
		elif direction.y > 0:
			$AnimatedSprite2D.play("Down")
		else:
			$AnimatedSprite2D.play("Up")
	else:
		$AnimatedSprite2D.play("Idle")
		
