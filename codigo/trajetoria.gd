extends Node2D

# Pontinhos que mostram o caminho que a bola vai fazer.

var pontos = PackedVector2Array()


func _draw():
	for i in pontos.size():
		var tam = 6.0 - i * 0.25
		draw_circle(pontos[i], tam + 2, Color(0, 0, 0, 0.6 - i * 0.03))
		draw_circle(pontos[i], tam, Color(1, 1, 1, 1.0 - i * 0.05))
