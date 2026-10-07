extends Area2D

# Cartao arremessado pelo juiz: voa em arco, girando.

var vermelho = false
var velocity = Vector2.ZERO
var gravidade = 900


func _ready():
	if vermelho:
		$Sprite.texture = preload("res://graficos/interface/cartao_vermelho.png")
	$SomCartao.play()


func _physics_process(delta):
	velocity.y += gravidade * delta
	position += velocity * delta
	rotation += 10 * delta


func _on_body_entered(corpo):
	if corpo == Partida.heroi:
		corpo.receber_dano(2 if vermelho else 1, global_position.x)
		queue_free()
	elif corpo is StaticBody2D or corpo is AnimatableBody2D:
		queue_free()


func _on_visivel_screen_exited():
	queue_free()
