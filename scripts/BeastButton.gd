extends TextureButton

signal change_main_image(main_image, animal_name, en_animal_name)
export(Texture) var main_image
export(String) var animal_name
export(String) var en_animal_name
var choiced: bool = false


func _on_BeastButton_pressed():
	for beast_button in get_tree().get_nodes_in_group("beast_buttons"):
		beast_button.modulate = Color(1,1,1)
		beast_button.choiced = false
	modulate = Color("#76EE85")
	choiced = true
	emit_signal("change_main_image", main_image, animal_name, en_animal_name)
