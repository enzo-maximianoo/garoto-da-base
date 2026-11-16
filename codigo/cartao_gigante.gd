extends Area2D

# O CARTAO VERMELHO gigante do tecnico: vai em direcao ao heroi,
# cresce enquanto gira e depois volta para a mao do tecnico (bumerangue).

var dono = null
var direcao = 1
var rapido = false
var velocidade = 520
var tempo = 0.0
var voltando = false


func _ready():
	if rapido:
		velocidade = 680
		$Brilho.emitting = true


func _physics_process(delta):
	tempo += delta
	rotation += 14 * delta
	scale = Vector2.ONE * min(1.0 + tempo * 1.5, 2.4)
	if not voltando:
		position.x += direcao * velocidade * delta
		position.y += sin(tempo * 6) * 60 * delta
		if tempo > 1.1:
			voltando = true
	else:
		if not is_instance_valid(dono):
			queue_free()
			return
		var alvo = dono.global_position + Vector2(0, -150)
		global_position = global_position.move_toward(alvo, velocidade * 1.1 * delta)
		if global_position.distance_to(alvo) < 30:
			queue_free()


func _on_body_entered(corpo):
	if corpo == Partida.heroi:
		corpo.receber_dano(2, global_position.x)
