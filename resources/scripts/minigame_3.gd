extends Node2D
@onready var timer: Node2D = $Player/Timer
@onready var player: CharacterBody2D = $Player
@onready var checkpoint: Area2D = $checkpoint
@onready var checkpoint_2: Area2D = $checkpoint2

var i = 0
var time = Global.diff
var respawn : Vector2
var uloc=0

# Called when the node enters the scene tree for the first time
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	player.respawn()
		#cheats for testing
	if Input.is_action_just_pressed("traverse"):
		uloc += 1
		match uloc:
			1:
				player.global_position = Vector2(-3582.0,614.0)
			2:
				player.global_position = Vector2(-1926.0,601.0)
			3:
				player.global_position = Vector2(-1217.0,410.0)
			4:
				uloc = 0
	match player.health:
		2:
			$Player/CanvasLayer/HBoxContainer/TextureButton3.hide()
		1:
			$Player/CanvasLayer/HBoxContainer/TextureButton2.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.hide()
		3:
			$Player/CanvasLayer/HBoxContainer/TextureButton.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton2.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.show()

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
	TransitonScene.transition()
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
