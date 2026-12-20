extends Node
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var color_rect_2: ColorRect = $ColorRect2

var diff 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		get_tree().paused = !get_tree().paused 
		color_rect_2.visible= !color_rect_2.visible
func transition():
	animation_player.play("fade_transition")
	await animation_player.animation_finished
