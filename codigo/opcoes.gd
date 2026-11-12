extends Control

# Volume da musica e dos efeitos, e tela cheia.

func _ready():
	$Caixa/Musica.value = db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Musica")))
	$Caixa/Efeitos.value = db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Efeitos")))
	$Caixa/TelaCheia.button_pressed = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN


func _on_musica_value_changed(valor):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Musica"), linear_to_db(valor))


func _on_efeitos_value_changed(valor):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Efeitos"), linear_to_db(valor))
	$Teste.play()


func _on_tela_cheia_toggled(ligado):
	if ligado:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_voltar_pressed():
	Partida.trocar_tela("res://cenas/menu.tscn")
