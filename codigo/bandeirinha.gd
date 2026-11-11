extends "res://codigo/inimigo.gd"

# Bandeirinha: quando ve o heroi, corre atras dele dando pulos e gritando "Impedido!".

var perseguindo = false
var pulando = false


func comportamento(_delta, heroi):
	var d = distancia(heroi)
	if not perseguindo:
		$Sprite.play("parado")
		virar_para(heroi.global_position.x)
		if d < 560:
			perseguindo = true
			$Balao.dizer("Impedido!!")
		return
	if pulando:
		if is_on_floor() and velocity.y >= 0:
			pulando = false
		return
	virar_para(heroi.global_position.x)
	if d < 40:
		velocity.x = 0
		$Sprite.play("parado")
		return
	velocity.x = olhando * 190
	$Sprite.play("correndo")
	if is_on_floor() and $TimerPulo.is_stopped():
		pular_em_direcao(heroi)


func pular_em_direcao(heroi):
	pulando = true
	$Sprite.play("agachado")
	velocity.x = 0
	await get_tree().create_timer(0.18).timeout
	if morto:
		pulando = false
		return
	$Sprite.play("pulando")
	var dx = clamp(heroi.global_position.x - global_position.x, -330, 330)
	velocity = Vector2(dx * 1.3, -680)
	$TimerPulo.start()
	if randf() < 0.4:
		$Balao.dizer(["Impedido!", "Bandeira pra cima!", "Volta!"].pick_random())
