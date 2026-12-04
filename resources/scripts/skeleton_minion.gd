extends CharacterBody2D
@onready var animateds: AnimatedSprite2D = $AnimatedSprite2D
@onready var skeleAni: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D =$"../Player"

var direction_p:int


func _ready() -> void:
	pass # Replace with function body.



func _process(delta: float) -> void:
	if global_position.distance_to(player.global_position) <= 100:
		velocity.x = 0
		skeleAni.play("attack")
	elif player.position.x < position.x:
		direction_p= -1
		animateds.flip_h = 1
		velocity.x = -200
		skeleAni.play("walk")
	elif player.position.x > position.x:
		direction_p= 1
		animateds.flip_h = 0
		velocity.x = 200
		skeleAni.play("walk")
	else:
		direction_p = 0

	move_and_slide()
	print(global_position.distance_to(player.global_position))
	
