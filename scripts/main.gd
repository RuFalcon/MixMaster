extends Control

signal create_mixed_animal(choice1, choice2)

export(Array, Resource) onready var animals
#export(Array, Resource) onready var mixed_animals
var beast_button_scene = preload("res://scenes/BeastButton.tscn")
onready var grid_container = $MarginContainer/VBoxContainer/ScrollContainer/GridContainer
onready var choice_image = $MarginContainer/VBoxContainer/HBoxContainer/MainImage
onready var dublicate_image = $MarginContainer/VBoxContainer/HBoxContainer/DublicateImage
onready var title = $MarginContainer/VBoxContainer/Title
onready var next_button = $MarginContainer/VBoxContainer/NextButton
onready var next_button_text = $MarginContainer/VBoxContainer/NextButton/NextButtonText
onready var border = $MarginContainer/VBoxContainer/Border
onready var scroll_container = $MarginContainer/VBoxContainer/ScrollContainer
onready var description_image = $MarginContainer/VBoxContainer/DescriptionImage
onready var description_text = $MarginContainer/VBoxContainer/DescriptionImage/Label
onready var finish_buttons = $MarginContainer/VBoxContainer/Buttons

var parents_choiced = 0
var choice1: String
var choice2: String
var temp_choice: String

export(Texture) onready var siluet_image

onready var tween = get_node("Tween")

onready var particles = $particles
onready var blackhole = $Blackhole

var bus_idx = AudioServer.get_bus_index("Master")

onready var bubble_click = $sounds/BubbleClick
onready var button_click = $sounds/ButtonClick
onready var magic_sound = $sounds/MagicSound
onready var fanfare_sound = $sounds/Fanfare

onready var create_button_label = $MarginContainer/VBoxContainer/Buttons/BackButton/BackButtonText
onready var arena_button_label = $MarginContainer/VBoxContainer/Buttons/ArenaButton/ArenaButtonText


func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		title.text = "Pick a dad"
		next_button_text.text = "NEXT"
		create_button_label.text = "CREATE"
		arena_button_label.text = "FIGHT"
	Bridge.advertisement.show_banner()
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	if  BackgroundMusic.playing == false and Global.mute == false:
		BackgroundMusic.play()
	randomize()
	animals.shuffle()
	for i in range(animals.size()):
		var beast_button = beast_button_scene.instance()
		beast_button.texture_normal = animals[i].icon
		beast_button.main_image = animals[i].main_image
		beast_button.animal_name = animals[i].name
		beast_button.en_animal_name = animals[i].en_name
		grid_container.add_child(beast_button)
		beast_button.connect("change_main_image", self, "_on_BeastButton_change_main_image")
		

func _on_interstitial_state_changed(state):
	if state == "opened":
		AudioServer.set_bus_mute(bus_idx, true)
	else:
		AudioServer.set_bus_mute(bus_idx, false)
		
func _on_visibility_state_changed(state):
	if state == "hidden":
		AudioServer.set_bus_mute(bus_idx, true)
	else:
		AudioServer.set_bus_mute(bus_idx, false)
		

func _on_BeastButton_change_main_image(main_image, animal_name, en_animal_name):
	bubble_click.play()
	var changing_image
	if parents_choiced == 0:
		changing_image = choice_image
	else:
		changing_image = dublicate_image
	tween.interpolate_property(changing_image, "rect_scale",
			Vector2(1, 1), Vector2(0, 0), 0.8,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.8), "timeout")
	changing_image.texture = main_image
	tween.interpolate_property(changing_image, "rect_scale",
			Vector2(0, 0), Vector2(1, 1), 0.8,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	temp_choice = animal_name
	if Bridge.platform.language == "ru":
		title.text = animal_name
	if Bridge.platform.language == "en":
		title.text = en_animal_name
	next_button.disabled = false


func _on_NextButton_pressed():
	button_click.play()
	parents_choiced += 1
	for b_button in grid_container.get_children():
		if b_button.choiced == true:
			grid_container.remove_child(b_button)
	if parents_choiced == 1:
		dublicate_image.show()
		tween.interpolate_property(dublicate_image, "rect_scale",
			Vector2(0, 0), Vector2(1, 1), 0.8,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
		tween.start()
		tween.interpolate_property(choice_image, "rect_scale",
			Vector2(1, 1), Vector2(0.5, 0.5), 0.8,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
		tween.start()
		#choice1 = title.text
		choice1 = temp_choice
	if parents_choiced == 2:
		#choice2 = title.text
		choice2 = temp_choice
		animate_mix()
		#yield(get_tree().create_timer(1), "timeout")
		create_mixed_animal()
		parents_choiced = 0
		return
	#choice_image.texture = siluet_image
	next_button.disabled = true
	if Bridge.platform.language == "en":
		title.text = "Pick a mom"
	if Bridge.platform.language == "ru":
		title.text = "Выберите маму"
	if parents_choiced == 0:
		if Bridge.platform.language == "ru":
			next_button_text.text = "ДАЛЬШЕ"
		if Bridge.platform.language == "en":
			next_button_text.text = "NEXT"
	else:
		if Bridge.platform.language == "ru":
			next_button_text.text = "СОЗДАТЬ"
		if Bridge.platform.language == "en":
			next_button_text.text = "CREATE"
		
func animate_mix():
	tween.interpolate_property(dublicate_image, "rect_scale",
		Vector2(1, 1), Vector2(0.5, 0.5), 1,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(1), "timeout")
	magic_sound.play()
	tween.interpolate_property(blackhole, "scale",
		Vector2(0, 0), Vector2(3, 3), 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.1), "timeout")
	blackhole.show()
	tween.interpolate_property(choice_image, "rect_position:x",
		choice_image.rect_position.x, choice_image.rect_position.x + 300, 1,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(dublicate_image, "rect_position:x",
		dublicate_image.rect_position.x, dublicate_image.rect_position.x - 300, 1,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	#title.text = ""
	tween.interpolate_property(title, "visible_characters",
		-1, 0, 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.8), "timeout")
	dublicate_image.hide()
	choice_image.hide()
	yield(get_tree().create_timer(3), "timeout")
	tween.interpolate_property(blackhole, "scale",
		Vector2(3, 3), Vector2(0, 0), 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.1), "timeout")
	choice_image.show()
	blackhole.hide()
	tween.interpolate_property(choice_image, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	fanfare_sound.play()
	
		
func create_mixed_animal():
	next_button.hide()
	border.hide()
	scroll_container.hide()
	#yield(get_tree().create_timer(2), "timeout")
	yield(get_tree().create_timer(5), "timeout")
	for i in range(Global.mixed_animals.size()):
		if Global.mixed_animals[i].father == choice1 or Global.mixed_animals[i].father == choice2:
			if Global.mixed_animals[i].mother == choice2 or Global.mixed_animals[i].mother == choice1:
				Global.mixed_animals[i].enabled = true
				choice_image.texture = Global.mixed_animals[i].main_image
				if Bridge.platform.language == "ru":
					title.text = Global.mixed_animals[i].name
					description_text.text = Global.mixed_animals[i].description
				if Bridge.platform.language == "en":
					title.text = Global.mixed_animals[i].en_name
					description_text.text = Global.mixed_animals[i].en_description
				if not Global.mixed_animals[i].name in Global.enabled_animals:
					Global.enabled_animals.append(Global.mixed_animals[i].name)
				#Bridge.storage.set("enabled_animals", Global.enabled_animals, funcref(self, "_on_storage_set_completed"))
				print(Global.mixed_animals[i].name)
				print(Global.enabled_animals)
				tween.interpolate_property(title, "visible_characters",
					0, -1, 0.5,
					Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
				tween.start()
				break
	#for particle in particles.get_children():
		#particle.emitting = true
	tween.interpolate_property(description_image, "rect_position:y",
		description_image.rect_position.y, 730, 0.8,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(description_image, "modulate:a",
		0, 1, 0.8,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(finish_buttons, "rect_position:y",
		finish_buttons.rect_position.y, 1650, 1.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(finish_buttons, "modulate:a",
		0, 1, 1.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()

func _on_storage_set_completed(success):
	print("On Storage Set Completed, success: ", success)


func _on_BackButton_pressed():
	button_click.play()
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial()
	get_tree().reload_current_scene()


func _on_ArenaButton_pressed():
	button_click.play()
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial() 
	get_tree().change_scene("res://scenes/arena.tscn")


func _on_YandexAds_banner_loaded() -> void:
	$YandexAds.show_banner()
