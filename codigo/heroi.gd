extends CharacterBody2D

# O garoto da base. Anda, pula e chuta.
# Chute rapido: aperta J.

const BOLA = preload("res://cenas/bola.tscn")

var velocidade = 320
var forca_pulo = 780
var gravidade = 1700
var olhando = 1
var ocupado = false        # durante o chute


func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta

	if not ocupado:
		andar()
		if Input.is_action_just_pressed("chutar"):
			chute_rapido()
		if not ocupado:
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
