extends Node2D
@onready var timer: Node2D = $Player/Timer
@onready var player: CharacterBody2D = $Player
@onready var checkpoint: Area2D = $checkpoint
@onready var checkpoint_2: Area2D = $checkpoint2

var i = 0
var time = 80
var respawn : Vector2


# Called when the node enters the scene tree for the first time
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	player.respawn()

func _on_checkpoint_body_entered(body: Node2D) -> void:
	if body == player:
		respawn = checkpoint.global_position
		$checkpoint/AnimatedSprite2D.play("active")
		timer.Timer(time)


func _on_checkpoint_2_body_entered(body: Node2D) -> void:
	if body == player:
		respawn = checkpoint_2.global_position
		$checkpoint2/AnimatedSprite2D.play("active")


func _on_boundary_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(3)


func _on_lvl_2_pressed() -> void:
	get_tree().change_scene_to_file("res://resources/scenes/minigame_2.tscn")


func _on_saw_1_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(3)


func _on_on_body_entered(body: Node2D) -> void:
	if body == player:
		$fake_platform/AnimationPlayer.play("on")


func _on_on_body_exited(body: Node2D) -> void:
	if body == player:
		$fake_platform/AnimationPlayer.play_backwards("on")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player:
		get_tree().change_scene_to_file("res://resources/scenes/boss1_area.tscn")
