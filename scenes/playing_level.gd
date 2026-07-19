extends Node2D

@onready var p1 : Player = $Objects/P1
@onready var p2 : Player = $Objects/P2
@onready var ball: Ball = $Objects/Ball


func _ready() -> void:
	$Objects/P1.setup('p1')
	$Objects/P2.setup('p2')


func _on_goal_1_body_entered(_body: Node2D) -> void:
	player_scored(p2)


func _on_goal_2_body_entered(_body: Node2D) -> void:
	player_scored(p1)


func player_scored(player: Player) -> void:
	Data.score[player.player_name] += 1
	ball.reset()
	$Overlay/CanvasLayer/Score.update_score()
