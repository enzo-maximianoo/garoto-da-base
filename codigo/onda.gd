extends Area2D

# Onda de impacto que corre pelo chao. O heroi precisa pular por cima.

var direcao = 1
var velocidade = 380


func _physics_process(delta):
	position.x += direcao * velocidade * delta


func _on_body_entered(corpo):
	if corpo == Partida.heroi:
		corpo.receber_dano(1, global_position.x - direcao * 10)


func _on_tempo_timeout():
	queue_free()
