extends "res://codigo/chefe.gd"

# Robo VAR (chefe da cidade): dispara um raio pela tela ou pula e soca o chao.

const RAIO = preload("res://cenas/raio.tscn")
var proximo = 0


func fala_bravo():
	return "ERRO! ERRO! MODO REVISÃO ATIVADO!"


func atacar():
	proximo += 1
	if proximo % 2 == 1:
		$Sprite.play("apontando")
		await get_tree().create_timer(0.45).timeout
		if morto: return
		$Sprite.play("raio")
		$SomRaio.play()
		var raio = RAIO.instantiate()
		raio.direcao = olhando
		get_parent().add_child(raio)
		raio.global_position = global_position + Vector2(olhando * 90, -110)
		if bravo:
			await get_tree().create_timer(0.3).timeout
			var raio2 = RAIO.instantiate()
			raio2.direcao = olhando
			get_parent().add_child(raio2)
			raio2.global_position = global_position + Vector2(olhando * 90, -40)
		await get_tree().create_timer(0.4).timeout
	else:
		$Sprite.play("pulando")
		velocity.y = -720
		await get_tree().create_timer(0.25).timeout
		while not is_on_floor() and not morto:
			await get_tree().physics_frame
		if morto: return
		$Sprite.play("soco_chao")
		soltar_ondas()
		await get_tree().create_timer(0.5).timeout
