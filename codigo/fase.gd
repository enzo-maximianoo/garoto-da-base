extends Node2D

# Script de todas as fases: musica e saida.

@export var nome_fase = "Fase 1 - O Morro"
@export var tem_chefe = false
@export var comprimento = 5200


func _ready():
	get_tree().paused = false
	$Heroi/Camera.limit_right = comprimento
	if has_node("Saida"):
		$Saida.visible = not tem_chefe
		$Saida.monitoring = not tem_chefe
	$Musica.play()


func _on_saida_body_entered(corpo):
	if corpo == $Heroi:
		Partida.ganhar_pontos(200)
		Partida.proxima_fase()
