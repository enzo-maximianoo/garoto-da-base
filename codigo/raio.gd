extends Area2D

# Raio disparado pela tela do VAR: anda reto.

var direcao = 1
var velocidade = 620


func _ready():
	$Desenho.scale.x = direcao


func _physics_process(delta):
	position.x += direcao * velocidade * delta


func _on_body_entered(corpo):
	if corpo == Partida.heroi:
		corpo.receber_dano(1, global_position.x - direcao * 10)
		queue_free()


func _on_visivel_screen_exited():
	queue_free()
