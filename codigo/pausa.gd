extends CanvasLayer

# Menu de pausa (Esc ou P).

func _ready():
	visible = false


func _unhandled_input(event):
	if event.is_action_pressed("pausar"):
		if get_tree().paused and not visible:
			return   # o jogo esta congelado pela apresentacao
		alternar()


func alternar():
	visible = not visible
	get_tree().paused = visible


func _on_continuar_pressed():
	alternar()


func _on_menu_pressed():
	Partida.trocar_tela("res://cenas/menu.tscn")
