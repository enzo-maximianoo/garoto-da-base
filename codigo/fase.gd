extends Node2D

# Script de todas as fases: musica, apresentacao dos inimigos e saida.

@export var nome_fase = "Fase 1 - O Morro"
@export var tem_chefe = false
@export var fala_inicio = "Bora, é agora!"
@export var comprimento = 5200


func _ready():
	get_tree().paused = false
	$HUD.mostrar_fase(nome_fase)
	$Heroi/Camera.limit_right = comprimento
	if has_node("Saida"):
		$Saida.visible = not tem_chefe
		$Saida.monitoring = not tem_chefe
	$Musica.play()
	$Heroi.parado_no_comeco = true
	await get_tree().create_timer(0.6).timeout
	$Heroi.parado_no_comeco = false
	$Heroi/Balao.dizer(fala_inicio)


func apresentar(inimigo):
	$Apresentacao.mostrar(inimigo)


func _on_saida_body_entered(corpo):
	if corpo == $Heroi:
		Partida.ganhar_pontos(200)
		Partida.proxima_fase()


func _on_buraco_body_entered(corpo):
	# caiu fora do mapa: perde uma vida e volta para o comeco do trecho
	if corpo == $Heroi:
		$Heroi.receber_dano(1, $Heroi.global_position.x)
		$Heroi.global_position = $Heroi.ultimo_chao
		$Heroi.velocity = Vector2.ZERO
