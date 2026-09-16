extends Control

# Tela inicial.

func _ready():
	get_tree().paused = false
	$Botoes/Jogar.grab_focus()
	for botao in $Botoes.get_children():
		botao.pivot_offset = botao.size / 2
		botao.mouse_entered.connect(_passou_mouse.bind(botao))
		botao.mouse_exited.connect(_saiu_mouse.bind(botao))
	var animacao = create_tween().set_loops()
	animacao.tween_property($Logo, "position:y", $Logo.position.y - 8, 1.2).set_trans(Tween.TRANS_SINE)
	animacao.tween_property($Logo, "position:y", $Logo.position.y, 1.2).set_trans(Tween.TRANS_SINE)


func _passou_mouse(botao):
	$Passar.play()
	create_tween().tween_property(botao, "scale", Vector2(1.06, 1.06), 0.08)


func _saiu_mouse(botao):
	create_tween().tween_property(botao, "scale", Vector2.ONE, 0.08)


func _on_jogar_pressed():
	$Clique.play()
	Partida.novo_jogo()
	Partida.trocar_tela("res://cenas/historia.tscn")


func _on_como_jogar_pressed():
	$Clique.play()
	Partida.trocar_tela("res://cenas/como_jogar.tscn")


func _on_opcoes_pressed():
	$Clique.play()
	Partida.trocar_tela("res://cenas/opcoes.tscn")


func _on_sair_pressed():
	get_tree().quit()
