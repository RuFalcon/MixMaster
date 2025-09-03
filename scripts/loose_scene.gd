extends Control

export(String) var main_scene
export(String) var arena_scene
export(String) var home_scene

onready var main_image = $MarginContainer/VBoxContainer/VBoxContainer/MainImage
onready var title = $MarginContainer/VBoxContainer/VBoxContainer/Title
onready var rating_label = $MarginContainer/VBoxContainer/VBoxContainer2/Label
onready var cup_image = $MarginContainer/VBoxContainer/VBoxContainer2/Cup
onready var buttons = $MarginContainer/VBoxContainer/Buttons

onready var tween = get_node("Tween")

var rating_label_global_pos
var cup_image_global_pos
var buttons_global_pos

var bus_idx = AudioServer.get_bus_index("Master")

onready var create_button_label = $MarginContainer/VBoxContainer/Buttons/CreateButton/CreateButtonLabel
onready var arena_button_label = $MarginContainer/VBoxContainer/Buttons/ArenaButton/ArenaButtonLabel

func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		title.text = "Defeat"
		rating_label.text = "Place in the rating"
		create_button_label.text = "CREATE"
		arena_button_label.text = "FIGHT"
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	rating_label_global_pos = rating_label.get_global_position()
	cup_image_global_pos = cup_image.get_global_position()
	buttons_global_pos = buttons.get_global_position()
	print(rating_label_global_pos)
	if Bridge.platform.id == "yandex":
		rating_label.show()
		cup_image.show()
	tween.interpolate_property(main_image, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(rating_label, "rect_global_position:y",
		rating_label_global_pos.y + 700, rating_label_global_pos.y, 1.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(cup_image, "rect_global_position:y",
		cup_image_global_pos.y + 700, cup_image_global_pos.y, 2,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(buttons, "rect_global_position:y",
		buttons_global_pos.y + 700, buttons_global_pos.y, 2.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	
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

func _on_CreateButton_pressed():
	yield(get_tree().create_timer(0.1), "timeout")
	$YandexAds.load_interstitial()
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial()
	get_tree().change_scene(main_scene)


func _on_ArenaButton_pressed():
	yield(get_tree().create_timer(0.1), "timeout")
	$YandexAds.load_interstitial()
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial()
	get_tree().change_scene(arena_scene)


func _on_HomeeButton_pressed():
	yield(get_tree().create_timer(0.1), "timeout")
	$YandexAds.load_interstitial()
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial()
	get_tree().change_scene(home_scene)


func _on_YandexAds_banner_loaded() -> void:
	$YandexAds.show_banner()


func _on_YandexAds_interstitial_loaded() -> void:
	$YandexAds.show_interstitial()
