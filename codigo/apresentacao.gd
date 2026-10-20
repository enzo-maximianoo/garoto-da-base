extends CanvasLayer

# Apresentacao do personagem: o jogo congela, a camera da um zoom no inimigo
# e um balao escreve, letra por letra, o que ele diz.

signal terminou

var escrevendo = false


func _ready():
	visible = false


func mostrar(inimigo):
	var fase = get_parent()
	var cam_heroi = fase.get_node("Heroi/Camera")
	var cam = fase.get_node("CameraApresentacao")
	var altura = inimigo.get_node("Forma").shape.size.y
	var zoom = clamp(300.0 / altura, 1.7, 2.6)
	var alvo = inimigo.global_position + Vector2(240.0 / zoom, -altura + 14)

	get_tree().paused = true
	fase.get_node("HUD").visible = false
	fase.get_node("Heroi/Balao").visible = false
	cam.global_position = cam_heroi.get_screen_center_position()
	cam.zoom = cam_heroi.zoom
	cam.make_current()

	# zoom no personagem
	var ida = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS).set_parallel()
	ida.tween_property(cam, "global_position", alvo, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	ida.tween_property(cam, "zoom", Vector2(zoom, zoom), 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	$SomZoom.play()
	await ida.finished

	# balao escrevendo a fala
	$Balao/Nome.text = inimigo.nome_exibido
	$Balao/Texto.text = inimigo.fala_apresentacao
	$Balao/Texto.visible_characters = 0
	$Dica.visible = false
	visible = true
	$Balao.scale = Vector2(0.2, 0.2)
	var abre = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	abre.tween_property($Balao, "scale", Vector2.ONE, 0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	escrevendo = true
	var total = $Balao/Texto.get_total_character_count()
	for i in total:
		if not escrevendo:
			break
		$Balao/Texto.visible_characters = i + 1
		if i % 2 == 0:
			$SomBip.play()
		await get_tree().create_timer(0.03).timeout
	$Balao/Texto.visible_characters = -1
	escrevendo = false
	$Dica.visible = true
	await terminou

	# volta para o heroi
	visible = false
	var volta = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS).set_parallel()
	volta.tween_property(cam, "global_position", cam_heroi.get_screen_center_position(), 0.35)
	volta.tween_property(cam, "zoom", cam_heroi.zoom, 0.35)
	await volta.finished
	cam_heroi.make_current()
	fase.get_node("HUD").visible = true
	get_tree().paused = false


func _unhandled_input(event):
	if not visible:
		return
	if event.is_action_pressed("avancar") or (event is InputEventMouseButton and event.pressed):
		get_viewport().set_input_as_handled()
		if escrevendo:
			escrevendo = false
		else:
			terminou.emit()
