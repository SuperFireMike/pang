extends Node2D

func _process(_delta: float) -> void:
	get_input()


func get_input() -> void:
	if Input.is_action_just_pressed('space'):
		call_deferred("change_scene")


func change_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/playing_level.tscn")
