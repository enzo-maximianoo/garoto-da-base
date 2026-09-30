extends CharacterBody2D

# O garoto da base. Anda, pula e chuta.
# Chute rapido: aperta J.  Chute mirado: segura J, mira com o mouse e solta J
# quando a barra de forca estiver no ponto certo.

const BOLA = preload("res://cenas/bola.tscn")

var velocidade = 320
var forca_pulo = 780
var gravidade = 1700
var olhando = 1
var ocupado = false        # durante chute
var mirando = false
var tempo_segurando = 0.0
var forca = 0.0            # de 0 a 1, sobe e desce sozinha
var forca_subindo = true


func _ready():
	Partida.heroi = self
	$Mira.visible = false
	$BarraForca.visible = false


func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta

	if mirando:
		atualizar_mira(delta)
	elif not ocupado:
		andar()
		if Input.is_action_pressed("chutar"):
			tempo_segurando += delta
			if tempo_segurando > 0.22 and is_on_floor():
				comecar_mira()
		elif tempo_segurando > 0:
			# soltou rapido: chute normal
			tempo_segurando = 0
			chute_rapido()
		if not ocupado and not mirando:
			escolher_animacao()

	move_and_slide()


func andar():
	var direcao = Input.get_axis("esquerda", "direita")
	velocity.x = direcao * velocidade
	if direcao != 0:
		virar(sign(direcao))
	if Input.is_action_just_pressed("pular") and is_on_floor():
		velocity.y = -forca_pulo
		$SomPulo.play()


func virar(lado):
	olhando = lado
	$Sprite.flip_h = (lado == -1)


func escolher_animacao():
	if not is_on_floor():
		$Sprite.play("pulando")
	elif velocity.x != 0:
		$Sprite.play("correndo")
	else:
		$Sprite.play("parado")


# ---------------- chutes ----------------

func chute_rapido():
	if not tem_bola():
		return
	ocupado = true
	velocity.x = 0
	$Sprite.play("chute")
	$SomChute.play()
	soltar_bola(Vector2(olhando, -0.12).normalized() * 650, false)
	await get_tree().create_timer(0.25).timeout
	ocupado = false


func comecar_mira():
	if not tem_bola():
		tempo_segurando = 0
		return
	mirando = true
	velocity.x = 0
	forca = 0.0
	forca_subindo = true
	$Sprite.play("preparando")
	$Mira.visible = true
	$BarraForca.visible = true


func atualizar_mira(delta):
	velocity.x = 0
	# a barra sobe e desce sozinha; o jogador precisa soltar na hora certa
	if forca_subindo:
		forca += delta * 1.6
		if forca >= 1.0:
			forca = 1.0
			forca_subindo = false
	else:
		forca -= delta * 1.6
		if forca <= 0.0:
			forca = 0.0
			forca_subindo = true
	$BarraForca.value = forca * 100
	if forca > 0.85:
		$BarraForca.modulate = Color(1, 0.9, 0.2)
	else:
		$BarraForca.modulate = Color(1, 1, 1)

	var alvo = get_global_mouse_position()
	var dir = (alvo - $PontoChute.global_position).normalized()
	virar(1 if dir.x >= 0 else -1)
	$Mira.global_position = alvo
	desenhar_trajetoria(dir * velocidade_do_chute())

	if not Input.is_action_pressed("chutar"):
		chute_mirado(dir)


func velocidade_do_chute():
	return 420 + forca * 680


func desenhar_trajetoria(vel):
	# pontinhos mostrando o caminho que a bola vai fazer
	var pontos = PackedVector2Array()
	var pos = $PontoChute.position
	for i in 14:
		pontos.append(pos)
		pos += vel * 0.05
		vel.y += 900 * 0.05
	$Trajetoria.pontos = pontos
	$Trajetoria.visible = true
	$Trajetoria.queue_redraw()


func chute_mirado(dir):
	mirando = false
	tempo_segurando = 0
	$Mira.visible = false
	$BarraForca.visible = false
	$Trajetoria.visible = false
	ocupado = true
	var perfeito = forca > 0.85
	$Sprite.play("chute_forte")
	$SomChuteForte.play()
	soltar_bola(dir * velocidade_do_chute(), perfeito)
	if perfeito:
		$Balao.dizer("Golaço!")
	await get_tree().create_timer(0.35).timeout
	ocupado = false


func tem_bola():
	if Partida.bolas <= 0:
		$Balao.dizer("Cadê a bola?")
		$SomSemBola.play()
		return false
	return true


func soltar_bola(vel, perfeito):
	Partida.mudar_bolas(-1)
	var bola = BOLA.instantiate()
	bola.velocity = vel
	bola.perfeito = perfeito
	get_parent().add_child(bola)
	bola.global_position = $PontoChute.global_position + Vector2(olhando * 10, 0)
