extends Node2D

@onready var p1 : Player = $Objects/P1
@onready var p2 : Player = $Objects/P2
@onready var ball: Ball = $Objects/Ball

@export var winner_score := 3


func _ready() -> void:
	$Objects/P1.setup('p1')
	$Objects/P2.setup('p2')


func _on_goal_1_body_entered(_body: Node2D) -> void:
	player_scored(p2)


func _on_goal_2_body_entered(_body: Node2D) -> void:
	player_scored(p1)


func player_scored(player: Player) -> void:
	Data.score[player.player_name] += 1
	if check_for_winner(player): return
	$Overlay/CanvasLayer/Score.update_score()
	$Timers/GoalPause.start()
	await $Timers/GoalPause.timeout
	ball.reset()


func check_for_winner(player: Player) -> bool:
	if Data.score[player.player_name] >= winner_score:
		call_deferred("change_scene")
		return true
	else:
		return false


func change_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/end_scene.tscn")
