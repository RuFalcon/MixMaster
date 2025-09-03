extends Control

export(Array, Resource) onready var mixed_animals

onready var animal_image = $MarginContainer/VBoxContainer/MainImage
onready var title = $MarginContainer/VBoxContainer/Title
onready var description_text = $MarginContainer/VBoxContainer/DescriptionImage/Label

onready var create_button_label = $MarginContainer/VBoxContainer/Buttons/BackButton/BackButtonText
onready var arena_button_label = $MarginContainer/VBoxContainer/Buttons/ArenaButton/ArenaButtonText

func _ready():
	if Bridge.platform.language == "en":
		create_button_label.text = "CREATE"
		arena_button_label.text = "FIGHT"
	Global.connect("create_mixed_animal", self, "_on_create_mixed_animal")


func _on_BackButton_pressed():
	get_tree().change_scene("res://scenes/main.tscn")


func _on_ArenaButton_pressed():
	get_tree().change_scene("res://scenes/arena.tscn")


func _on_create_mixed_animal(choice1, choice2):
	for mixed_animal in mixed_animals:
		if mixed_animal.father == choice1 or mixed_animal.father == choice2:
			if mixed_animal.mother == choice1 or mixed_animal.mother == choice2:
				mixed_animal.enabled == true
				animal_image.texture = mixed_animal.main_image
				if Bridge.platform.language == "ru":
					title.text = mixed_animal.name
					description_text.text = mixed_animal.description
				if Bridge.platform.language == "en":
					title.text = mixed_animal.en_name
					description_text.text = mixed_animal.en_description
				break
