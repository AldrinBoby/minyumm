extends CharacterBody2D
@onready var animateds: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D =$"../Player"
@onready var animatedp: AnimatedSprite2D = $"../Player/AnimatedSprite2D"
@onready var marker: Marker2D = $"../Node2D"

var skeleton = preload("res://resources/scenes/skeleton_minion.tscn")

var direction_p:int
var dead:bool = false
var hp = 3
var playerinrange:bool
var hit_reg:=false
static var times_dead = 0 


func _ready() -> void:
	animateds.play("spawn_animation")



func _physics_process(delta: float) -> void:
	
	print("timesdead",times_dead)
	
	if hp <= 0:
		hp=3
		spawn_skele()
	
		
	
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
		var skele2 = skeleton.instantiate()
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
	
	if global_position.distance_to(player.global_position) <= 100:
		playerinrange=true
	else:	
		playerinrange=false
func _on_animated_sprite_2d_frame_changed() -> void:
	if global_position.distance_to(player.global_position) <= 100:
		if animateds.animation=="attack" and animateds.frame==4 or animateds.frame==8:
			player.damage(1)
func spawn_skele():
	if times_dead <= 3:		
		var spawnpos = randf_range(-4129.0,-3038)
		var skele2 = skeleton.instantiate()
		get_parent().add_child(skele2)
		$AnimationPlayer.play("spawn_animation")
		skele2.global_position= Vector2(spawnpos,5633.0)
		times_dead +=1
		
	else:
		pass
