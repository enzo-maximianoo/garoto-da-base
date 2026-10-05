extends Sprite2D

# Estrelinha que aparece quando a bola ou o carrinho acertam alguem.

func _ready():
	scale = Vector2(0.3, 0.3) * base()
	rotation = randf() * TAU
	var animacao = create_tween().set_parallel()
	animacao.tween_property(self, "scale", Vector2.ONE * base(), 0.12)
	animacao.tween_property(self, "modulate:a", 0.0, 0.3).set_delay(0.12)
	animacao.chain().tween_callback(queue_free)


func base():
	return 0.69
