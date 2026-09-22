extends Node2D

# Plataforma que vai e volta sozinha.

@export var distancia = Vector2(240, 0)
@export var duracao = 2.5


func _ready():
	var animacao = create_tween().set_loops()
	animacao.set_trans(Tween.TRANS_SINE)
	animacao.tween_property($Corpo, "position", distancia, duracao)
	animacao.tween_property($Corpo, "position", Vector2.ZERO, duracao)
