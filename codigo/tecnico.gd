extends "res://codigo/chefe.gd"

# Tecnico rival (chefe final): arremessa o CARTAO VERMELHO gigante, que vai
# e volta como um bumerangue, e pula pisando forte no chao.

const CARTAO_GIGANTE = preload("res://cenas/cartao_gigante.tscn")
var proximo = 0


func fala_bravo():
	return "Chega! Agora é CARTÃO VERMELHO pra você!"


func atacar():
	proximo += 1
	if proximo % 3 != 0:
		$Sprite.play("arremesso")
		await get_tree().create_timer(0.35).timeout
		if morto: return
		$SomArremesso.play()
		var cartao = CARTAO_GIGANTE.instantiate()
		cartao.dono = self
		cartao.direcao = olhando
		cartao.rapido = bravo
		get_parent().add_child(cartao)
		cartao.global_position = global_position + Vector2(olhando * 60, -150)
		await get_tree().create_timer(0.6).timeout
	else:
		$Sprite.play("pulando")
		velocity.y = -760
		velocity.x = olhando * 200
		await get_tree().create_timer(0.25).timeout
		while not is_on_floor() and not morto:
			await get_tree().physics_frame
		if morto: return
		$Sprite.play("pisao")
		soltar_ondas()
		await get_tree().create_timer(0.6).timeout
