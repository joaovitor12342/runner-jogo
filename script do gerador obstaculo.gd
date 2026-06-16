extends Node2D

var ObstaculoCena = preload("res://Cenas/obstaculo.tscn")
var timer = 0  

func _ready() -> void:
	print("gerador iniciado!")

func _process(delta: float) -> void:
	timer += delta
	print(timer)
	if timer >= 2:
		timer = 0
		print("gerando obstáculo!")
		var novo = ObstaculoCena.instantiate()
		novo.position = Vector2(1200, 530)
		novo.z_index = 10  
		add_child(novo)
