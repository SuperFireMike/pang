extends Node2D

@onready var main_scene : PackedScene = preload("res://scenes/playing_level.tscn")

func _process(_delta: float) -> void:
	get_input()


func get_input() -> void:
	if Input.is_anything_pressed():
		get_tree().change_scene_to_packed(main_scene)
