extends Control

# A historia do comeco: 3 cenas com texto e o vestiario para escolher o time.

const CENAS = [
	["res://graficos/historia/cena1.png", "Todo fim de tarde, no campinho do morro, um garoto fazia a bola parecer mágica... e alguém estava de olho."],
	["res://graficos/historia/cena2.png", "Seu Tonho, o olheiro do bairro, trouxe a notícia: três clubes grandes queriam o garoto na base!"],
	["res://graficos/historia/cena3.png", "O primeiro dia no clube. Atrás daquela porta, três camisas esperavam por ele."],
]

var etapa = 0            # 0..2 cenas, 3 vestiario
var escrevendo = false


func _ready():
	get_tree().paused = false
	$Vestiario.visible = false
	mostrar_cena(0)


func mostrar_cena(i):
	etapa = i
	$Imagem.texture = load(CENAS[i][0])
	$Imagem.scale = Vector2.ONE
	var zoom = create_tween()
	zoom.tween_property($Imagem, "scale", Vector2(1.06, 1.06), 6.0)
	escrever(CENAS[i][1])


func escrever(texto):
	$Caixa/Texto.text = texto
	$Caixa/Texto.visible_characters = 0
	$Caixa/Dica.visible = false
	escrevendo = true
	for i in texto.length():
		if not escrevendo:
			break
		$Caixa/Texto.visible_characters = i + 1
		if i % 2 == 0:
			$Bip.play()
		await get_tree().create_timer(0.03).timeout
	$Caixa/Texto.visible_characters = -1
	escrevendo = false
	$Caixa/Dica.visible = true


func _unhandled_input(event):
	var apertou = event.is_action_pressed("avancar") or (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT)
	if not apertou or etapa == 3:
		return
	if escrevendo:
		escrevendo = false
		return
	if etapa < 2:
		mostrar_cena(etapa + 1)
	else:
		abrir_vestiario()


# ---------------- vestiario ----------------

func abrir_vestiario():
	etapa = 3
	$Imagem.visible = false
	$Caixa.visible = false
	$Vestiario.visible = true
	for i in 3:
		var armario = $Vestiario/Armarios.get_child(i)
		armario.mouse_entered.connect(_acender.bind(i))
		armario.mouse_exited.connect(_apagar.bind(i))
		armario.pressed.connect(_escolher.bind(i))
	_apagar(0)


func _acender(i):
	for j in 3:
		$Vestiario/Luzes.get_child(j).visible = (j == i)
		$Vestiario/Sombras.get_child(j).visible = (j != i)
	$Clique.play()


func _apagar(_i):
	for j in 3:
		$Vestiario/Luzes.get_child(j).visible = false
		$Vestiario/Sombras.get_child(j).visible = false


func _escolher(i):
	$Escolha.play()
	Partida.ir_para_fase(0)
