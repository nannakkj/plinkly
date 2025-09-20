extends Node2D

@export var ball_scene: PackedScene
@onready var shape = $Area2D/CollisionShape2D.shape as RectangleShape2D

var spawn_time = 3
var spawn_timer = 0

func _process(delta: float) -> void:
	SpawnBallTimer()

func SpawnBallTimer():
	if spawn_timer <= 0:
		SpawnBall()
		spawn_timer = spawn_time
	spawn_timer -= get_process_delta_time()

func SpawnBall():
	var ball_spawn = ball_scene.instantiate()
	var pos = Vector2.ZERO
	var shape_x = shape.size.x
	
	pos.x = randf_range(-((shape_x / 2) - (shape_x / 6)), (shape_x / 2) - (shape_x / 6))
	
	ball_spawn.position = pos
	add_child(ball_spawn)
	print(Global.money, "   ", Global.money_to_get)
