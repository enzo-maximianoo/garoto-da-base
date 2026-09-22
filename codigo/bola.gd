extends CharacterBody2D

# A bola chutada. Tem gravidade, quica no chao e gira enquanto voa.

var gravidade = 900
var parada = false
var tempo_no_chao = 0.0


func _physics_process(delta):
	velocity.y += gravidade * delta
	$Sprite.rotation += velocity.x * delta * 0.02

	var colisao = move_and_collide(velocity * delta)
	if colisao:
		# quica perdendo um pouco de forca
		velocity = velocity.bounce(colisao.get_normal()) * 0.6
		if abs(velocity.y) < 60 and colisao.get_normal().y < -0.5:
			velocity.y = 0
		if not parada:
			$SomQuique.play()

	if not parada and velocity.length() < 50:
		tempo_no_chao += delta
		if tempo_no_chao > 0.3:
			ficar_parada()


func ficar_parada():
	parada = true
	velocity = Vector2.ZERO
	$Some.start()
	$Pisca.play("piscar_devagar")


func _on_some_timeout():
	queue_free()
