extends CharacterBody2D
var direction= Vector2(1,1).normalized()
var speed = 700


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if direction.x < 0:
		$AnimatedSprite2D.flip_h = 1 
	else:
		$AnimatedSprite2D.flip_h = 0
	velocity= direction*speed
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		direction= direction.bounce(collision.get_normal())
