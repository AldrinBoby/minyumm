extends Node2D
@onready var timer: Node2D = $Player/Timer
@onready var player: CharacterBody2D = $Player
@onready var checkpoint: Area2D = $checkpoint
@onready var checkpoint_2: Area2D = $checkpoint2

var uloc = 0
var time = Global.diff
var respawn : Vector2


# Called when the node enters the scene tree for the first time
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	player.respawn()

	#cheats for testing
	if Input.is_action_just_pressed("traverse"):
		uloc += 1
		match uloc:
			1:
				player.global_position = Vector2(-3556.0,573.0)
			2:
				player.global_position = Vector2(-2658.0,481.0)
			3:
				player.global_position = Vector2(-2182.0,490.0)
			4:
				player.global_position = Vector2(-1054.0,485.0)
			5:
				player.global_position = Vector2(109.0,521.0)
			6:
				player.global_position = Vector2(1085.0,508.0)
			7:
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


func _on_ball_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(1)


func _on_boundary_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(3)
		
		
		
# code for the platforms{

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player:
		$falling/falling_pf2/AnimationPlayer.play("fall")
		await  get_tree().create_timer(0.3).timeout
		$falling/falling_pf2/falling_platform/CollisionShape2D.set_deferred("disabled",true)
		
func _on_area_2d_body_exited(body: Node2D) -> void:
	await  get_tree().create_timer(3).timeout
	$falling/falling_pf2.position = Vector2(-1926.0,524.0)
	$falling/falling_pf2/falling_platform/CollisionShape2D.set_deferred("disabled",false)

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body == player:
		$falling/falling_pf4/AnimationPlayer.play("fall4")
		await  get_tree().create_timer(0.3).timeout
		$falling/falling_pf4/falling_platform/CollisionShape2D.set_deferred("disabled",true)
		
func _on_area_2d_2_body_exited(body: Node2D) -> void:
	await  get_tree().create_timer(3).timeout
	$falling/falling_pf4.position = Vector2(-530.0,8.0)
	$falling/falling_pf4/falling_platform/CollisionShape2D.set_deferred("disabled",false)


func _on_area_2d_3_body_entered(body: Node2D) -> void:
	if body == player:
		$falling/falling_pf3/AnimationPlayer.play("fall3")
		await  get_tree().create_timer(0.3).timeout
		$falling/falling_pf3/falling_platform/CollisionShape2D.set_deferred("disabled",true)

func _on_area_2d_3_body_exited(body: Node2D) -> void:
	await  get_tree().create_timer(3).timeout
	$falling/falling_pf3.position = Vector2(-252.0,353.0)
	$falling/falling_pf3/falling_platform/CollisionShape2D.set_deferred("disabled",false)
# }


func _on_saw_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(3)


func _on_saw_2_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(3)

func _on_saw_3_body_entered(body: Node2D) -> void:
	if body == player:
		player.damage(3)


func _on_trophy_body_entered(body: Node2D) -> void:
	if body == player:
		$trophy/AudioStreamPlayer2D.playing = 1
		timer.hide()
		timer.time = 10000.0


func _on_lvl_2_pressed() -> void:
	TransitonScene.transition()
	
	get_tree().change_scene_to_file("res://resources/scenes/minigame_3.tscn")
