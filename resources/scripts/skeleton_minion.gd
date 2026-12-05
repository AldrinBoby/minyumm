extends CharacterBody2D
@onready var animateds: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D =$"../Player"

var direction_p:int
var dead:bool = false
var hp = 20


func _ready() -> void:
	pass # Replace with function body.



func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("l"):
		dead = true
	if dead == true:
		if animateds.animation != "death":
			animateds.play("death")
	elif dead ==false:
		if global_position.distance_to(player.global_position) <= 100:
			velocity.x = 0
			animateds.play("attack")
		elif player.position.x < position.x:
			direction_p= -1
			animateds.flip_h = 1
			velocity.x = -200
			animateds.play("walk")
		elif player.position.x > position.x:
			direction_p= 1
			animateds.flip_h = 0
			velocity.x = 200
			animateds.play("walk")
		else:
			direction_p = 0

	move_and_slide()
	print(player.health)

func _on_animated_sprite_2d_frame_changed() -> void:
	if global_position.distance_to(player.global_position) <= 100:
		if animateds.animation=="attack" and animateds.frame==4 or animateds.frame==8:
			player.damage(1)
