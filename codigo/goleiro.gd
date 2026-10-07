extends "res://codigo/inimigo.gd"

# Goleiro: patrulha a area dele, corre atras do heroi e mergulha (bote).
# Bola chutada de frente ele AGARRA e larga no chao. So toma dano de:
# carrinho, bola pelas costas ou chute perfeito.

var inicio_x = 0.0
var andando_para = -1
var mergulhando = false
var defendendo = false


func _ready():
	inicio_x = global_position.x


func comportamento(delta, heroi):
	if mergulhando or defendendo:
		if is_on_floor() and mergulhando:
			velocity.x = move_toward(velocity.x, 0, 900 * delta)
		return
	var d = distancia(heroi)
	if d < 400 and abs(heroi.global_position.y - global_position.y) < 160:
		virar_para(heroi.global_position.x)
		if d < 200 and $TimerBote.is_stopped():
			mergulhar()
		else:
			velocity.x = olhando * 150
			$Sprite.play("andando")
	else:
		if global_position.x < inicio_x - 160:
			andando_para = 1
		elif global_position.x > inicio_x + 160:
			andando_para = -1
		velocity.x = andando_para * 80
		virar_para(global_position.x + andando_para)
		$Sprite.play("andando")


func mergulhar():
	mergulhando = true
	$Sprite.play("agachado")
	velocity.x = 0
	await get_tree().create_timer(0.3).timeout
	if morto:
		return
	$Sprite.play("mergulho")
	velocity = Vector2(olhando * 560, -260)
	await get_tree().create_timer(0.65).timeout
	mergulhando = false
	$TimerBote.start()


func levar_dano(origem):
	var e_bola = origem.has_method("agarrar")
	if e_bola and not origem.perfeito and not morto:
		# a bola vem de frente? (andando na direcao contraria de onde ele olha)
		if sign(origem.velocity.x) != olhando or origem.velocity.x == 0:
			defender(origem)
			return true
	return super.levar_dano(origem)


func defender(bola):
	defendendo = true
	velocity.x = 0
	$Sprite.play("defendendo")
	$SomDefesa.play()
	bola.agarrar(global_position + Vector2(olhando * 30, -70))
	$Balao.dizer(["Aqui não passa!", "Fácil demais!", "Tá na minha luva!"].pick_random())
	await get_tree().create_timer(0.7).timeout
	if is_instance_valid(bola):
		bola.largar(olhando)
		$Balao.dizer("Pega se for capaz!")
	defendendo = false
