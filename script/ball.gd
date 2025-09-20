extends RigidBody2D
@export var area: Area2D
var valor = 1
func _ready() -> void:
	area.connect("body_entered", Callable(self, "Bateu"))
	
func Bateu(body):
	if body.is_in_group("ball_obs"):
		valor += body.point
