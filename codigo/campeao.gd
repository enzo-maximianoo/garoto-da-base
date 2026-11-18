extends Control

# Tela final: o garoto virou profissional!

var quadro = 0


func _ready():
	get_tree().paused = false
	$Garoto.material.set_shader_parameter("cor_time", Partida.cor_time())
	$Confete.color = Partida.cor_time().lightened(0.2)
	$Confete2.color = Partida.cor2_time()
	$Texto.text = "Do campinho do morro ao estádio lotado.\nO garoto da base agora é o camisa 10 do %s!" % Partida.nome_time()
	$Pontos.text = "Pontuação final: %d" % Partida.pontos
	$Botoes/Menu.grab_focus()


func _on_troca_pose_timeout():
	quadro = (quadro + 1) % 3
	$Garoto.texture = load("res://graficos/historia/comemora_%d.png" % quadro)


func _on_menu_pressed():
	Partida.trocar_tela("res://cenas/menu.tscn")


func _on_jogar_pressed():
	Partida.novo_jogo()
	Partida.trocar_tela("res://cenas/historia.tscn")
