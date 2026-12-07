extends RichTextLabel

func _process(_delta: float) -> void:
	rotation_degrees = sin(Time.get_ticks_msec() * 0.0015) * 3.0
	scale = Vector2.ONE * (1.0 + sin(Time.get_ticks_msec() * 0.002) * 0.02)
	
