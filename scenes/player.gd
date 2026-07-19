class_name Player
extends CharacterBody2D

@export var speed := 600
var direction: Vector2
var player_name := 'p1'


func _physics_process(_delta: float) -> void:
	get_input()
	velocity = direction * speed
	move_and_slide()


func get_input() -> void:
	direction.y = Input.get_axis(Data.movement_buttons[player_name]['up'], Data.movement_buttons[player_name]['down'])


func setup(p_name: String) -> void:
	self.player_name = p_name
