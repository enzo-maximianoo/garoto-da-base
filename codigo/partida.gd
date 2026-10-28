extends Node

# Guarda tudo que precisa passar de uma tela para outra:
# vidas, bolas, pontos, o time escolhido e quais inimigos ja foram apresentados.

const TIMES = [
	{"nome": "Rubro-Negro FC", "cor": Color(0.85, 0.08, 0.1), "cor2": Color(0.08, 0.08, 0.08)},
	{"nome": "Alvinegro EC", "cor": Color(0.12, 0.12, 0.14), "cor2": Color(0.95, 0.95, 0.95)},
	{"nome": "Verdão da Vila", "cor": Color(0.1, 0.6, 0.22), "cor2": Color(0.95, 0.95, 0.95)},
]
const FASES = ["res://cenas/fase_favela.tscn", "res://cenas/fase_cidade.tscn", "res://cenas/fase_estadio.tscn"]

var vidas = 5
var vidas_max = 5
var bolas = 5
var bolas_max = 9
var pontos = 0
var time = 0
var fase = 0
var apresentados = []
var heroi = null

signal mudou


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	criar_tecla("esquerda", [KEY_A, KEY_LEFT])
	criar_tecla("direita", [KEY_D, KEY_RIGHT])
	criar_tecla("pular", [KEY_W, KEY_SPACE, KEY_UP])
	criar_tecla("chutar", [KEY_J])
	criar_tecla("carrinho", [KEY_K])
	criar_tecla("pausar", [KEY_ESCAPE, KEY_P])
	criar_tecla("avancar", [KEY_SPACE, KEY_ENTER])


func criar_tecla(nome, teclas):
	if InputMap.has_action(nome):
		return
	InputMap.add_action(nome)
	for t in teclas:
		var ev = InputEventKey.new()
		ev.physical_keycode = t
		InputMap.action_add_event(nome, ev)


func cor_time():
	return TIMES[time]["cor"]


func cor2_time():
	return TIMES[time]["cor2"]


func nome_time():
	return TIMES[time]["nome"]


func novo_jogo():
	vidas = vidas_max
	bolas = 5
	pontos = 0
	fase = 0
	apresentados = []


func ganhar_pontos(qtd):
	pontos += qtd
	mudou.emit()


func mudar_bolas(qtd):
	bolas = clamp(bolas + qtd, 0, bolas_max)
	mudou.emit()


func ganhar_vida():
	vidas = min(vidas + 1, vidas_max)
	mudou.emit()


func perder_vida(qtd):
	vidas = max(vidas - qtd, 0)
	mudou.emit()


func ir_para_fase(numero):
	fase = numero
	get_tree().paused = false
	get_tree().change_scene_to_file.call_deferred(FASES[numero])


func proxima_fase():
	ir_para_fase(fase + 1)


func trocar_tela(caminho):
	get_tree().paused = false
	get_tree().change_scene_to_file.call_deferred(caminho)
