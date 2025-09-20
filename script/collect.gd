extends Area2D


func _ready() -> void:
	connect("body_entered", Callable(self, "Entrou"))
	
func Entrou(body):
	if body.is_in_group("ball"):
		Global.AddMoneyToGet(body.valor)
		body.queue_free()
