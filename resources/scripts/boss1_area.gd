extends Node2D
@onready var timer: Node2D = $Player/Timer
@onready var player: CharacterBody2D = $Player
@onready var checkpoint: Area2D = $checkpoint
@onready var checkpoint_2: Area2D = $checkpoint2
@onready var playeranimation: AnimatedSprite2D = $Player/AnimatedSprite2D
@onready var skeleton_minion: CharacterBody2D = $skeleton_minion

var i = 0
var time = 80
var respawn : Vector2
var skeletons = 1 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

		
		
	match player.health:
		1:
			$Player/CanvasLayer/HBoxContainer/TextureButton2.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton4.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton5.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton6.hide()
		2:
			$Player/CanvasLayer/HBoxContainer/TextureButton3.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton4.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton5.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton6.hide()
		3:
			$Player/CanvasLayer/HBoxContainer/TextureButton.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton2.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton4.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton5.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton6.hide()
		4:
			$Player/CanvasLayer/HBoxContainer/TextureButton.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton2.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton4.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton5.hide()
			$Player/CanvasLayer/HBoxContainer/TextureButton6.hide()
		5:
			$Player/CanvasLayer/HBoxContainer/TextureButton.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton2.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton4.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton5.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton6.hide()
		6:
			$Player/CanvasLayer/HBoxContainer/TextureButton.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton2.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton3.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton4.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton5.show()
			$Player/CanvasLayer/HBoxContainer/TextureButton6.show()
			
	player.respawn()
	if skeleton_minion.times_dead > 3  and $skull.hp<=0:
		get_tree().change_scene_to_file("res://resources/scenes/end_credits.tscn") 
		print("wonn")
	print(skeleton_minion.times_dead,$skull.hp)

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
