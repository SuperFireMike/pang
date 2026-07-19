extends Control

var score := Data.score

func _ready() -> void:
	update_score()


func update_score() -> void:
	$Label.text = '%s - %s' % [score['p1'], score['p2']]
