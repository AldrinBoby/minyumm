extends CharacterBody2D
@onready var hurt: AudioStreamPlayer2D = $sounds/hurt
@onready var jump: AudioStreamPlayer2D = $sounds/jump
@onready var footstep: AudioStreamPlayer2D = $sounds/footstep
@onready var player: CharacterBody2D = $"../Player"

@onready var animated: AnimatedSprite2D = $AnimatedSprite2D
@export var health = 3
const SPEED = 550.0
const JUMP_VELOCITY = -425.0
var playa_in_flappy:bool=false


func _ready() -> void:
	$"..".respawn = global_position

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("buff"):
		health+=6
		
# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.playing = 1
	if (animated.animation == "jump" or animated.animation == "fall") and Input.is_action_just_pressed("ui_accept")and playa_in_flappy==true:
		velocity.y = JUMP_VELOCITY
		jump.playing = 1
		

# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("a", "d")
	if direction:
		velocity.x = move_toward(velocity.x,direction * SPEED,SPEED*4*delta)
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED*delta*4)
		
#setting the animations
	if Input.is_action_just_pressed("l"):
			animated.play("attack")
			velocity.x = 0
			
	if animated.animation == "attack" and animated.is_playing():
		pass
	elif velocity.y < 0:

		animated.play("jump")
		if direction > 0:
			animated.flip_h=0
		if direction < 0:
			animated.flip_h=1
	elif velocity.y > 0:
		animated.play("fall")

	elif direction >= 1:
		animated.play("run")
		animated.flip_h = 0
		footstep.playing = 1
	elif direction <= -1:
		animated.play("run")
		animated.flip_h = 1
		footstep.playing = 1
	elif direction == 0:
		animated.play("idle")
	if $Timer.time < 0:
		get_tree().reload_current_scene()
	move_and_slide()
	
func damage(amount:int):
	health -= amount
	health = max(health,0)
	if health <= 3:
		hurt.playing = 1
	

		
func respawn():
		#Adds the respawn
	if health == 0:
		global_position = $"..".respawn
		health = 3


func _on_doublehump_area_body_entered(body: Node2D) -> void:
	if body == player:
		playa_in_flappy=true

		print("eneter")


func _on_doublehump_area_body_exited(body: Node2D) -> void:
	if body == player:
		playa_in_flappy=false
