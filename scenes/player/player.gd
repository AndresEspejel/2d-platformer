extends CharacterBody2D

@export var speet = 180
@export var jump_speet = 330
@export var gravity = 980


@onready var animate_sprite_2d: AnimatedSprite2D = $AnimateSprite2D


var is_facing_right = true


func _physics_process(delta: float) -> void:
	jump(delta)
	move_x()
	flip()
	update_animations()
	move_and_slide()
	


func update_animations():
	if not is_on_floor():
		if velocity.y < 0:
			animate_sprite_2d.play("jump")
		else:
			animate_sprite_2d.play("fall")
		return

	if velocity.x != 0:
		animate_sprite_2d.play("run")
	else:
		animate_sprite_2d.play("idle")

func jump(delta):
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_speet
	
	if not is_on_floor():
		velocity.y += gravity * delta
	

func flip():
	if (is_facing_right and velocity.x < 0) or (not is_facing_right and velocity.x > 0):
		scale.x *=-1
		is_facing_right = not is_facing_right

func move_x():
	var input_axis = Input.get_axis("left","right")
	velocity.x = input_axis * speet
