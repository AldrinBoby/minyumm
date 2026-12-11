extends CharacterBody2D
@onready var animateds: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D =$"../Player"
@onready var animatedp: AnimatedSprite2D = $"../Player/AnimatedSprite2D"
@onready var animation_player: AnimationPlayer = $AnimationPlayer


var direction_p:int
var dead:bool = false
var hp = 3
var playerinrange:bool
var hit_reg:=false

func _ready() -> void:
	animation_player.play("spawn_animation")



func _physics_process(delta: float) -> void:
	if animatedp.animation =="attack" and animatedp.frame==1 and not hit_reg and playerinrange ==true:
		hp -=1
		hit_reg=true
	if animatedp.animation !="attack":
		hit_reg=false
	if hp == 0:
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
	if global_position.distance_to(player.global_position) <= 100:
		playerinrange=true
	else:	
		playerinrange=false
func _on_animated_sprite_2d_frame_changed() -> void:
	if global_position.distance_to(player.global_position) <= 100:
		if animateds.animation=="attack" and animateds.frame==4 or animateds.frame==8:
			player.damage(1)
