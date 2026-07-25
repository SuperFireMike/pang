class_name Score
extends Control

var score := Data.score

func _ready() -> void:
	update_score()


func update_score() -> void:
	$Label.text = '%s - %s' % [score['p1'], score['p2']]


func get_current_winner() -> String:
	if score['p1'] > score['p2']:
		return 'P1'
	elif score['p2'] > score['p1']:
		return 'P2'
	else:
		return 'DRAW'


func reset() -> void:
	score['p1'] = 0
	score['p2'] = 0
