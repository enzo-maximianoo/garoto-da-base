extends CharacterBody2D

# A bola chutada. Tem gravidade, quica no chao e pode ricochetear num inimigo
# e acertar outro. Quando para no chao, o heroi pode pegar de volta.

var perfeito = false       # chute no ponto certo da barra: atravessa a defesa do goleiro
var gravidade = 900
var acertos = 0
var max_acertos = 2
var parada = false
var tempo_no_chao = 0.0
var ja_acertou = []
var segurada = false       # quando o goleiro agarra


func _ready():
	if perfeito:
		max_acertos = 3
		$Rastro.emitting = true
		$Sprite.modulate = Color(1, 0.95, 0.6)


func _physics_process(delta):
	if segurada:
		return
	velocity.y += gravidade * delta
	$Sprite.rotation += velocity.x * delta * 0.02

	var colisao = move_and_collide(velocity * delta)
	if colisao:
		# quica perdendo um pouco de forca
		velocity = velocity.bounce(colisao.get_normal()) * 0.6
		if abs(velocity.y) < 60 and colisao.get_normal().y < -0.5:
			velocity.y = 0
		if not parada:
			$SomQuique.play()

	if not parada and velocity.length() < 50:
		tempo_no_chao += delta
		if tempo_no_chao > 0.3:
			ficar_parada()


func ficar_parada():
	parada = true
	velocity = Vector2.ZERO
	$Rastro.emitting = false
	$Sprite.modulate = Color(1, 1, 1)
	$Some.start()
	$Pisca.play("piscar_devagar")


func _on_area_body_entered(corpo):
	if parada or segurada:
		return
	if corpo.has_method("levar_dano") and not corpo in ja_acertou:
		ja_acertou.append(corpo)
		var defendeu = corpo.levar_dano(self)
		if defendeu:
			return
		acertos += 1
		var estrela = preload("res://cenas/impacto.tscn").instantiate()
		get_parent().add_child(estrela)
		estrela.global_position = global_position
		# kikada: a bola sobe e volta um pouco, podendo pegar outro inimigo
		velocity = Vector2(-velocity.x * 0.55, -420)
		$SomQuique.play()
		if acertos >= max_acertos:
			velocity.x *= 0.5


func _on_area_pegar_body_entered(corpo):
	if parada and corpo == Partida.heroi:
		Partida.mudar_bolas(1)
		Partida.heroi.get_node("SomPegar").play()
		queue_free()


func _on_some_timeout():
	queue_free()


# chamadas pelo goleiro
func agarrar(onde):
	segurada = true
	velocity = Vector2.ZERO
	$Rastro.emitting = false
	global_position = onde
	$Area/Forma.set_deferred("disabled", true)


func largar(direcao):
	segurada = false
	velocity = Vector2(direcao * 160, -200)
	perfeito = false
	tempo_no_chao = 0.0
	parada = false
	$Area/Forma.set_deferred("disabled", false)
