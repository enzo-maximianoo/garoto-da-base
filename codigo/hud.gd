extends CanvasLayer

# Mostra vidas (coracoes), bolas e pontos.

func _ready():
	Partida.mudou.connect(atualizar)
	atualizar()


func atualizar():
	var coracoes = $Topo/Coracoes.get_children()
	for i in coracoes.size():
		coracoes[i].modulate = Color(1, 1, 1) if i < Partida.vidas else Color(0.2, 0.2, 0.2, 0.6)
	$Topo/Bolas/Quantidade.text = "x %d" % Partida.bolas
	$Topo/Pontos/Quantidade.text = "%05d" % Partida.pontos
