extends "res://codigo/inimigo.gd"

# Base dos chefes (VAR e tecnico): so comecam quando o heroi entra na arena,
# atacam de tempos em tempos e ficam bravos com metade da vida.

signal vida_mudou(atual, maximo)

var vida_max = 0
var ativo = false
var bravo = false
var atacando = false
var velocidade = 90


func _ready():
	vida_max = vida


func comportamento(_delta, heroi):
	if not ativo:
		velocity.x = 0
		$Sprite.play("parado")
		return
	if atacando:
		if is_on_floor():
			velocity.x = 0
		return
	virar_para(heroi.global_position.x)
	if distancia(heroi) > 140:
		velocity.x = olhando * velocidade
		$Sprite.play("andando")
	else:
		velocity.x = 0
		$Sprite.play("parado")


func ativar():
	ativo = true
	$TimerAtaque.start()
	vida_mudou.emit(vida, vida_max)


func checar_apresentacao(_heroi):
	pass   # o chefe e apresentado pela arena


func levar_dano(origem):
	if not ativo or morto:
		return false
	vida -= 2 if ("perfeito" in origem and origem.perfeito) else 1
	vida_mudou.emit(max(vida, 0), vida_max)
	$SomDano.play()
	$Efeito.play("dano")
	if vida <= 0:
		morrer()
		return false
	if vida <= vida_max / 2 and not bravo:
		ficar_bravo()
	return false


func ficar_bravo():
	bravo = true
	velocidade *= 1.6
	$TimerAtaque.wait_time *= 0.65
	$Sprite.self_modulate = Color(1, 0.75, 0.75)
	atacando = true
	$Sprite.play("bravo")
	$Balao.dizer(fala_bravo())
	await get_tree().create_timer(0.8).timeout
	atacando = false


func fala_bravo():
	return "Agora eu fiquei bravo!"


func _on_timer_ataque_timeout():
	if morto or not ativo or atacando:
		return
	atacando = true
	await atacar()
	atacando = false


func atacar():
	pass


func morrer():
	morto = true
	ativo = false
	$TimerAtaque.stop()
	Partida.ganhar_pontos(pontos)
	$SomCaiu.play()
	$Sprite.play("dano")
	$Balao.dizer(fala_derrota)
	collision_layer = 0
	$Contato.set_deferred("monitoring", false)
	$Efeito.play("sumir")
	var fase = get_tree().current_scene
	if fase.has_method("chefe_derrotado"):
		fase.chefe_derrotado()
	await $Efeito.animation_finished
	queue_free()


# soca o chao e solta ondas para os dois lados
func soltar_ondas():
	$SomImpacto.play()
	var cena = preload("res://cenas/onda.tscn")
	for lado in [-1, 1]:
		var onda = cena.instantiate()
		onda.direcao = lado
		get_parent().add_child(onda)
		onda.global_position = Vector2(global_position.x + lado * 70, global_position.y)
	var cam = Partida.heroi.get_node("Camera")
	cam.tremer()
