extends Node2D
@export var misslies_scene:PackedScene
@onready var misslies_instance = get_parent().get_node("misslies")

func restart_misslies():
	if is_instance_valid(misslies_instance):
		misslies_instance.queue_free()
	misslies_instance = misslies_scene.instantiate()
	get_parent().add_child(misslies_instance)
