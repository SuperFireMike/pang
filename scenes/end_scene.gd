extends Node2D

var in_scene_change := false

func _ready() -> void:
	var winner_label: Label = $CanvasLayer/Label
	var winner: String = $CanvasLayer/Score.get_current_winner()
	if winner == 'DRAW':
		winner_label.text = winner
	else:
		winner_label.text = '%s WON!' % [winner]


func _process(_delta: float) -> void:
	if not in_scene_change and Input.is_action_just_pressed('space'):
		in_scene_change = true
		call_deferred("change_scene")


func change_scene() -> void:
	$CanvasLayer/Score.reset()
	get_tree().change_scene_to_file("res://scenes/start_screne.tscn")
