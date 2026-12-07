extends Node2D
@onready var blip: AudioStreamPlayer2D = $AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_start_pressed() -> void:
	Global.diff = 70
	get_tree().change_scene_to_file("res://resources/scenes/level_selector.tscn")


func _on_start_mouse_entered() -> void:
	blip.play()


func _on_settings_mouse_entered() -> void:
	blip.play()


func _on_quit_mouse_entered() -> void:
	blip.play()


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://resources/scenes/settings.tscn")
