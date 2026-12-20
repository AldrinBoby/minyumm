extends CharacterBody2D
@onready var animatedp: AnimatedSprite2D = $"../Player/AnimatedSprite2D"
@onready var animateds: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = $"../Player"
@onready var hit: AudioStreamPlayer2D = $hit


var direction= Vector2(1,1).normalized()
var speed = 700
var hit_reg = false
var playerinrange = false
var max_hp = 2
var hp=2
var dead
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if global_position.distance_to(player.global_position) <= 150:
		playerinrange=true
	else:
		playerinrange=false


	if animatedp.animation =="attack" and animatedp.frame==1 and not hit_reg and playerinrange ==true:
		hp -=1
		hit.play()
		hit_reg=true
	if animatedp.animation !="attack":
		hit_reg=false
	if hp == 0:
		dead = true
	if dead == true:
		if animateds.animation != "dead":
			animateds.play("dead")


	if direction.x < 0:
		$AnimatedSprite2D.flip_h = 1 
	else:
		$AnimatedSprite2D.flip_h = 0
	velocity= direction*speed
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		direction= direction.bounce(collision.get_normal())


func _on_dmg_body_entered(body: Node2D) -> void:
	if body==$"../Player":
		$"../Player".damage(1)
