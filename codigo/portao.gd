extends Area2D

# Portoes do estadio: abrem quando o chefe cai. Atravessar = campeao!

var aberto = false


func _ready():
	monitoring = false


func abrir():
	aberto = true
	$Sprite.texture = preload("res://graficos/cenarios/portao_aberto.png")
	$Bloqueio/Forma.set_deferred("disabled", true)
	$SomPortao.play()
	set_deferred("monitoring", true)


func _on_body_entered(corpo):
	if aberto and corpo == Partida.heroi:
		Partida.ganhar_pontos(500)
		Partida.trocar_tela("res://cenas/campeao.tscn")
