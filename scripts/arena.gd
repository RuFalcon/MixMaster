extends Control

#export(Array, Resource) onready var mixed_animals

onready var images: Array = [
	$MarginContainer/VBoxContainer/HBoxContainer/TextureRect2,
	$MarginContainer/VBoxContainer/HBoxContainer/TextureRect,
	$MarginContainer/VBoxContainer/HBoxContainer/TextureRect3,
]
export(String) var enemy_search_scene

var mixed_button_scene = preload("res://scenes/MixedButton.tscn")
onready var grid_container = $MarginContainer/VBoxContainer/ScrollContainer/GridContainer
onready var battle_button = $MarginContainer/VBoxContainer/BattleButton


export(Texture) onready var siluet_image

onready var tween = get_node("Tween")

var bus_idx = AudioServer.get_bus_index("Master")

onready var bubble_click = $BubbleClick

onready var title = $MarginContainer/VBoxContainer/Title
onready var battle_button_label = $MarginContainer/VBoxContainer/BattleButton/BattleButtonLabel

func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		title.text = "Pick a fighter"
		battle_button_label.text = "BATTLE!"
	Bridge.advertisement.show_banner()
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	if  BackgroundMusic.playing == false and Global.mute == false:
		BackgroundMusic.play()
	for i in range(Global.mixed_animals.size()):
		#if Global.mixed_animals[i].enabled == true:
		if Global.mixed_animals[i].name in Global.enabled_animals:
			var mixed_button = mixed_button_scene.instance()
			mixed_button.get_node("AnimalImage").texture = Global.mixed_animals[i].main_image
			mixed_button.main_image = Global.mixed_animals[i].main_image
			grid_container.add_child(mixed_button)
			mixed_button.connect("choose_warrior", self, "_on_choose_warrior")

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

func _on_choose_warrior(main_image, choiced):
	bubble_click.play()
	if choiced:
		if Global.choiced_images.size() < 3:
			tween.interpolate_property(images[0], "rect_scale",
					Vector2(1, 1), Vector2(0, 0), 0.5,
					Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
			tween.start()
			yield(get_tree().create_timer(0.5), "timeout")
			images[0].texture = main_image
			tween.interpolate_property(images[0], "rect_scale",
				Vector2(0, 0), Vector2(1, 1), 0.5,
				Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
			tween.start()
			Global.choiced_images[main_image] = images[0]
			battle_button.disabled = false
			if Global.choiced_images.size() == 3:
				disable_buttons()
			images.pop_front()
	else:
		for key in Global.choiced_images.keys():
			if key == main_image:
				images.push_front(Global.choiced_images[key])
				Global.choiced_images.erase(key)
				if Global.choiced_images.size() <= 0:
					battle_button.disabled = true
				enable_buttons()
		if images.size() > 0:
			tween.interpolate_property(images[0], "rect_scale",
					Vector2(1, 1), Vector2(0, 0), 0.5,
					Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
			tween.start()
			yield(get_tree().create_timer(0.5), "timeout")
			images[0].texture = siluet_image
			tween.interpolate_property(images[0], "rect_scale",
				Vector2(0, 0), Vector2(1, 1), 0.5,
				Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
			tween.start()
			


func disable_buttons():
	for mixed_button in grid_container.get_children():
		if mixed_button.choiced == false:
			mixed_button.disabled = true
			
func enable_buttons():
	for mixed_button in grid_container.get_children():
		mixed_button.disabled = false


func _on_BattleButton_pressed():
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial() 
	get_tree().change_scene(enemy_search_scene)


func _on_YandexAds_banner_loaded() -> void:
	$YandexAds.show_banner()
