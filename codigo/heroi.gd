extends CharacterBody2D

# O garoto da base. Por enquanto so anda e pula.

var velocidade = 320
var forca_pulo = 780
var gravidade = 1700
var olhando = 1


func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta

	andar()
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
