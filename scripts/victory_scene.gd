extends Control

export(String) var main_scene
export(String) var arena_scene
export(String) var home_scene

onready var main_image = $MarginContainer/VBoxContainer/VBoxContainer/MainImage
onready var title = $MarginContainer/VBoxContainer/VBoxContainer/Title
onready var scores_label = $MarginContainer/VBoxContainer/VBoxContainer/Scores
onready var rating_label = $MarginContainer/VBoxContainer/VBoxContainer2/Label
onready var rating_label2 = $MarginContainer/VBoxContainer/VBoxContainer2/Cup/RatingLabel
onready var cup_image = $MarginContainer/VBoxContainer/VBoxContainer2/Cup
onready var buttons = $MarginContainer/VBoxContainer/VBoxContainer2/Buttons

onready var tween = get_node("Tween")

var rating_label_global_pos
var cup_image_global_pos
var buttons_global_pos
var bus_idx = AudioServer.get_bus_index("Master")

var leaderboard_name = "mix"

onready var social_container = $MarginContainer/VBoxContainer/VBoxContainer2/SocialContainer
var options

onready var favourites_button = $MarginContainer/VBoxContainer/VBoxContainer2/SocialContainer/FavouritesButton
onready var friends_button = $MarginContainer/VBoxContainer/VBoxContainer2/SocialContainer/FriendsButton
onready var share_button = $MarginContainer/VBoxContainer/VBoxContainer2/SocialContainer/ShareButton

onready var create_button_label = $MarginContainer/VBoxContainer/VBoxContainer2/Buttons/CreateButton/CreateButtonLabel
onready var arena_button_label = $MarginContainer/VBoxContainer/VBoxContainer2/Buttons/ArenaButton/ArenaButtonLabel

func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		title.text = "Victory!"
		scores_label.text = "+ 100 scores"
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
	if Bridge.platform.id == "vk":
		social_container.show()
	match Bridge.platform.id:
		"yandex":
			options = {
				"leaderboardName": leaderboard_name,
				"includeUser": true,
				"quantityAround": 10,
				"quantityTop": 10
			}
		"vk":
			options = {
				"link": "https://vk.com/app51972995",
				"text": "Приглашайте друзей в игру!"
			}
	Bridge.leaderboard.get_entries(options , funcref(self, "_on_get_entries_completed"))
	tween.interpolate_property(main_image, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(scores_label, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 1,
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
	tween.interpolate_property(favourites_button, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 3,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(friends_button, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 3.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	tween.interpolate_property(share_button, "rect_scale",
		Vector2(0, 0), Vector2(1, 1), 4,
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


func _on_HomeButton_pressed():
	yield(get_tree().create_timer(0.1), "timeout")
	$YandexAds.load_interstitial()
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial()
	get_tree().change_scene(home_scene)

func _on_get_entries_completed(success, entries):
	for entry in entries:
		if entry.id == Bridge.player.id:
			rating_label2.text = str(entry.rank)


func _on_FavouritesButton_pressed() -> void:
	Bridge.social.add_to_favorites()


func _on_FriendsButton_pressed() -> void:
	Bridge.social.invite_friends(options)


func _on_ShareButton_pressed() -> void:
	 Bridge.social.share(options)


func _on_YandexAds_banner_loaded() -> void:
	$YandexAds.show_banner()


func _on_YandexAds_interstitial_loaded() -> void:
	$YandexAds.show_interstitial()
