extends Node2D

var ItemCena = preload("res://Cenas/item.tscn")
var timer = 0

func _process(delta: float) -> void:
	timer += delta
	if timer >= 1.5:
		timer = 0
		var novo = ItemCena.instantiate()
		novo.position = Vector2(1300, randi_range(330, 530))
		novo.z_index = 10
		add_child(novo)
