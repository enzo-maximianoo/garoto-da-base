extends CanvasLayer

# Mostra vidas (coracoes), bolas, pontos, o nome da fase e a barra do chefe.

func _ready():
	Partida.mudou.connect(atualizar)
	$Chefe.visible = false
	$Topo/Time.text = Partida.nome_time()
	$Topo/Time.modulate = Partida.cor_time().lightened(0.35)
	atualizar()


func atualizar():
	var coracoes = $Topo/Coracoes.get_children()
	for i in coracoes.size():
		coracoes[i].modulate = Color(1, 1, 1) if i < Partida.vidas else Color(0.2, 0.2, 0.2, 0.6)
	$Topo/Bolas/Quantidade.text = "x %d" % Partida.bolas
	$Topo/Pontos/Quantidade.text = "%05d" % Partida.pontos


func mostrar_fase(nome):
	$NomeFase.text = nome
	$NomeFase.modulate.a = 1.0
	var animacao = create_tween()
	animacao.tween_interval(2.0)
	animacao.tween_property($NomeFase, "modulate:a", 0.0, 0.8)


func mostrar_chefe(nome):
	$Chefe.visible = true
	$Chefe/Nome.text = nome


func atualizar_chefe(atual, maximo):
	$Chefe/Barra.max_value = maximo
	$Chefe/Barra.value = atual


func esconder_chefe():
	$Chefe.visible = false
