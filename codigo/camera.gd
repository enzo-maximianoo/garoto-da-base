extends Camera2D

# Camera que segue o heroi e sabe tremer (pancadas dos chefes).

var forca_tremor = 0.0


func _process(delta):
	if forca_tremor > 0:
		offset = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * forca_tremor
		forca_tremor = move_toward(forca_tremor, 0, 40 * delta)
	else:
		offset = Vector2.ZERO


func tremer(forca = 10.0):
	forca_tremor = forca
