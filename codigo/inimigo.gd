extends CharacterBody2D

# Base de todos os inimigos: gravidade, vida, dano, apresentacao e balao de fala.
# Cada inimigo (juiz, goleiro...) herda deste script e escreve o seu "comportamento".

@export var tipo = "juiz"
@export var nome_exibido = "Seu Arnaldo"
@export_multiline var fala_apresentacao = "Aqui quem manda sou eu!"
@export var vida = 3
@export var pontos = 100
@export var falas_dano = ["Ei!", "Falta!"]
@export var fala_derrota = "Isso não vale!"

var gravidade = 1700
var olhando = -1
var morto = false
var atordoado = 0.0


func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta
	if morto:
		velocity.x = move_toward(velocity.x, 0, 1500 * delta)
		move_and_slide()
		return
	var heroi = Partida.heroi
	if heroi and is_instance_valid(heroi):
		checar_apresentacao(heroi)
	if atordoado > 0:
		atordoado -= delta
		velocity.x = move_toward(velocity.x, 0, 900 * delta)
	elif heroi and is_instance_valid(heroi) and not heroi.derrotado:
		comportamento(delta, heroi)
	else:
		velocity.x = 0
	move_and_slide()
	for corpo in $Contato.get_overlapping_bodies():
		if corpo == heroi:
			heroi.receber_dano(1, global_position.x)


# cada inimigo escreve a sua versao
func comportamento(_delta, _heroi):
	pass


func virar_para(x):
	olhando = 1 if x > global_position.x else -1
	$Sprite.flip_h = (olhando == 1)   # os desenhos olham para a esquerda


func distancia(heroi):
	return abs(heroi.global_position.x - global_position.x)


func checar_apresentacao(heroi):
	if tipo in Partida.apresentados:
		return
	if distancia(heroi) < 620 and abs(heroi.global_position.y - global_position.y) < 300:
		Partida.apresentados.append(tipo)
		var fase = get_tree().current_scene
		if fase.has_method("apresentar"):
			fase.apresentar(self)


# chamada pela bola, pelo carrinho... devolve true se o inimigo defendeu
func levar_dano(origem):
	if morto:
		return false
	var qtd = 1
	if "perfeito" in origem and origem.perfeito:
		qtd = 2
	vida -= qtd
	$SomDano.play()
	$Efeito.play("dano")
	if vida <= 0:
		morrer()
		return false
	var lado = 1 if global_position.x > origem.global_position.x else -1
	velocity = Vector2(lado * 220, -180)
	atordoado = 0.35
	$Sprite.play("dano")
	if randf() < 0.5:
		$Balao.dizer(falas_dano.pick_random())
	return false


func morrer():
	morto = true
	Partida.ganhar_pontos(pontos)
	$SomCaiu.play()
	$Sprite.play("dano")
	$Balao.dizer(fala_derrota)
	collision_layer = 0
	$Contato.set_deferred("monitoring", false)
	velocity = Vector2(-olhando * 150, -300)
	$Efeito.play("sumir")
	await $Efeito.animation_finished
	queue_free()
