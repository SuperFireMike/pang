class_name Ball
extends RigidBody2D

@export var player_contact_speedup := 1.2
var start_speed := 450
var hit_player := false
var player : Player
var needs_reset := false
var start_position : Vector2

func _ready() -> void:
	start_position = position
	apply_central_impulse(Vector2.RIGHT * start_speed)


func _on_body_entered(body: Node) -> void:
	if body is Player:
		hit_player = true
		player = body as Player
		$AudioStreamPlayer2D.play()


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if needs_reset:
		needs_reset = false
		state.transform.origin = start_position
		state.linear_velocity = Vector2(sign(state.linear_velocity.x) * start_speed, 0)
	if hit_player:
		hit_player = false
		state.linear_velocity += player.velocity * 0.35
		state.linear_velocity *= player_contact_speedup


func reset() -> void:
	needs_reset = true
