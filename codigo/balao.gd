extends Node2D

# Balaozinho de fala que aparece em cima dos personagens.

func _ready():
	visible = false


func dizer(texto, tempo = 2.0):
	$Fundo/Texto.text = texto
	var fonte = $Fundo/Texto.get_theme_font("font")
	var largura = max(80, fonte.get_string_size(texto, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x + 40)
	$Fundo.size = Vector2(largura, 76)
	$Fundo/Texto.size = Vector2(largura - 32, 34)
	$Fundo/Texto.visible_ratio = 0.0
	visible = true
	var animacao = create_tween()
	animacao.tween_property($Fundo/Texto, "visible_ratio", 1.0, 0.03 * texto.length())
	$Sumir.start(tempo)


func _on_sumir_timeout():
	visible = false
