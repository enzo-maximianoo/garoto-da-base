extends "res://codigo/inimigo.gd"

# Juiz: anda de um lado para o outro. Quando o heroi chega perto,
# para e arremessa cartoes em arco. A cada 3 cartoes, um e vermelho (tira 2 vidas).

const CARTAO = preload("res://cenas/cartao.tscn")

var inicio_x = 0.0
var andando_para = -1
var cartoes = 0
var jogando = false
var avisou = false


func _ready():
	inicio_x = global_position.x


func comportamento(_delta, heroi):
	if jogando:
		velocity.x = 0
		return
	if distancia(heroi) < 520:
		velocity.x = 0
		virar_para(heroi.global_position.x)
		$Sprite.play("parado")
		if not avisou:
			avisou = true
			$Balao.dizer("Volta aqui, moleque!")
		if $TimerCartao.is_stopped():
			$TimerCartao.start()
	else:
		# patrulha perto de onde nasceu
		if global_position.x < inicio_x - 120:
			andando_para = 1
		elif global_position.x > inicio_x + 120:
			andando_para = -1
		velocity.x = andando_para * 70
		virar_para(global_position.x + andando_para)
		$Sprite.play("andando")


func _on_timer_cartao_timeout():
	if morto or not Partida.heroi:
		return
	if distancia(Partida.heroi) > 560:
		$TimerCartao.stop()
		return
	jogando = true
	$Sprite.play("cartao")
	$SomApito.play()
	await get_tree().create_timer(0.3).timeout
	if morto:
		return
	cartoes += 1
	var cartao = CARTAO.instantiate()
	cartao.vermelho = (cartoes % 3 == 0)
	get_parent().add_child(cartao)
	cartao.global_position = global_position + Vector2(olhando * 20, -90)
	# arremesso em arco: calcula a velocidade para cair perto do heroi
	# tempo de voo ~1.2 s (sobe e desce ate a altura do heroi)
	var dx = Partida.heroi.global_position.x - cartao.global_position.x
	cartao.velocity = Vector2(clamp(dx / 1.2, -420, 420), -480)
	$Balao.dizer("Vermelho!" if cartao.vermelho else "Amarelo!")
	await get_tree().create_timer(0.35).timeout
	jogando = false
