extends Area2D

var velocidade = 800

func _physics_process(delta: float) -> void:
	position.x -= velocidade * delta

func _on_body_entered(body: Node2D) -> void:
	body.pontos += 1
	queue_free()
