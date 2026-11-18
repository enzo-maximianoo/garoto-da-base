extends Control

# Fim de jogo.

func _ready():
	get_tree().paused = false
	$Pontos.text = "Pontos: %d" % Partida.pontos
	$Fundo.material.set_shader_parameter("cor_time", Partida.cor_time())
	$Botoes/Tentar.grab_focus()


func _on_tentar_pressed():
	var fase = Partida.fase
	var pontos = Partida.pontos
	Partida.novo_jogo()
	Partida.pontos = pontos / 2
	Partida.ir_para_fase(fase)


func _on_menu_pressed():
	Partida.trocar_tela("res://cenas/menu.tscn")
