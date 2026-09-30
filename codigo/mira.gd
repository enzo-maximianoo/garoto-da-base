extends Node2D

# Desenha a mira (um circulo com uma cruz) no lugar do mouse.

func _process(_delta):
	rotation += 0.04


func _draw():
	draw_arc(Vector2.ZERO, 16, 0, TAU, 24, Color(1, 1, 1), 3)
	draw_arc(Vector2.ZERO, 16, 0, TAU, 24, Color(1, 0.4, 0.1), 1)
	for a in 4:
		var d = Vector2.RIGHT.rotated(a * PI / 2)
		draw_line(d * 8, d * 24, Color(1, 1, 1), 3)
