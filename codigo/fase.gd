extends Node2D

# Script de todas as fases: musica, apresentacao dos inimigos, arena do chefe e saida.

@export var nome_fase = "Fase 1 - O Morro"
@export var tem_chefe = false
@export var final = false          # true so no estadio (portoes -> tela de campeao)
@export var fala_inicio = "Bora, é agora!"
@export var comprimento = 5200

var luta_comecou = false
var chefe_vencido = false


func _ready():
	get_tree().paused = false
	$HUD.mostrar_fase(nome_fase)
	$Heroi/Camera.limit_right = comprimento
	if has_node("Fundo/Imagem") and $Fundo/Imagem.material:
		$Fundo/Imagem.material.set_shader_parameter("cor_time", Partida.cor_time())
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


# ------------------ chefe ------------------

func _on_arena_body_entered(corpo):
	if corpo != $Heroi or luta_comecou:
		return
	luta_comecou = true
	$ParedeArena/Forma.set_deferred("disabled", false)
	$ParedeArena.visible = true
	$Musica.stop()
	$MusicaChefe.play()
	var chefe = $Chefe
	chefe.vida_mudou.connect($HUD.atualizar_chefe)
	$HUD.mostrar_chefe(chefe.nome_exibido)
	if has_node("Telao"):
		$Telao.text = chefe.nome_exibido.to_upper()
	await $Apresentacao.mostrar(chefe)
	chefe.ativar()


func chefe_derrotado():
	chefe_vencido = true
	$HUD.esconder_chefe()
	$MusicaChefe.stop()
	$SomTorcida.play()
	$ParedeArena/Forma.set_deferred("disabled", true)
	$ParedeArena.visible = false
	if final:
		if has_node("Telao"):
			$Telao.text = "CAMPEÃO!"
		$Portao.abrir()
		$Heroi/Balao.dizer("Os portões abriram!")
	else:
		$Saida.visible = true
		$Saida.set_deferred("monitoring", true)
		$Heroi/Balao.dizer("Próxima parada: o estádio!")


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
