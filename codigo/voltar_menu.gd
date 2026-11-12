extends Control

# Telas simples com um botao "Voltar" (como jogar).

func _on_voltar_pressed():
	Partida.trocar_tela("res://cenas/menu.tscn")


func _unhandled_input(event):
	if event.is_action_pressed("pausar"):
		_on_voltar_pressed()
