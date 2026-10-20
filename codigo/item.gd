extends Area2D

# Itens: energetico (+1 vida), pacote de bolas (+3 bolas) e medalha (+50 pontos).

@export_enum("vida", "bolas", "medalha") var tipo = "medalha"

var base_y = 0.0
var tempo = 0.0


func _ready():
	base_y = position.y
	tempo = randf() * 3
	if tipo == "vida":
		$Sprite.texture = preload("res://graficos/interface/energetico.png")
	elif tipo == "bolas":
		$Sprite.texture = preload("res://graficos/interface/pacote_bolas.png")


func _process(delta):
	tempo += delta
	position.y = base_y + sin(tempo * 3) * 5


func _on_body_entered(corpo):
	if corpo != Partida.heroi:
		return
	if tipo == "vida":
		if Partida.vidas >= Partida.vidas_max:
			return
		Partida.ganhar_vida()
		corpo.get_node("SomVida").play()
		corpo.get_node("Balao").dizer("Tô voando!")
	elif tipo == "bolas":
		Partida.mudar_bolas(3)
		corpo.get_node("SomBolas").play()
	else:
		Partida.ganhar_pontos(50)
		corpo.get_node("SomMedalha").play()
	queue_free()
