extends Node2D
@onready var player: CharacterBody2D = $"../../Player"
@onready var animate: AnimatedSprite2D = $Area2D/AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player:
		player.velocity.y = -500
		animate.play("jump") 


func _on_area_2d_body_exited(body: Node2D) -> void:
	animate.play("idle") 
