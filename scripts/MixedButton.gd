extends TextureButton

signal choose_warrior(main_image, path_to_image)

export(Texture) var main_image
var choiced = false


func _on_MixedButton_pressed():
	choiced = !choiced
	if choiced:
		modulate = Color("#76EE85")
	else:
		modulate = Color(1,1,1)
	emit_signal("choose_warrior", main_image, choiced)
	
