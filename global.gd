extends Node
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var diff 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func transition():
	animation_player.play("fade_transition")
	await animation_player.animation_finished
