extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Global.diff = 70
	get_tree().change_scene_to_file("res://resources/scenes/minigame_1.tscn")

func _on_button_2_pressed() -> void:
	Global.diff = 40
	get_tree().change_scene_to_file("res://resources/scenes/minigame_1.tscn")

func _on_button_3_pressed() -> void:
	Global.diff = 20
	get_tree().change_scene_to_file("res://resources/scenes/minigame_1.tscn")
