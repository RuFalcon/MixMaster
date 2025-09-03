extends Control

export(String) var main_scene
export(String) var arena_scene

#export(Array, Resource) var mixed_animals

var bus_idx = AudioServer.get_bus_index("Master")

onready var score_label = $MarginContainer/VBoxContainer/HBoxContainer/HBoxContainer/Score

onready var sound_button = $MarginContainer/VBoxContainer/HBoxContainer/SoundButton

export(Texture) var sound_on_texture
export(Texture) var sound_off_texture

onready var arena_button = $MarginContainer/VBoxContainer/Buttons/ArenaButton

onready var button_click = $ButtonClick

var leaderboard_name = "mix"

onready var leaderbord_container = $MarginContainer/VBoxContainer/LeaderboardPanel/VBoxContainer/LeaderbordContainer
onready var leaderbord_panel = $MarginContainer/VBoxContainer/LeaderboardPanel

onready var create_button_label = $MarginContainer/VBoxContainer/Buttons/CreateButton/CreateButtonLabel
onready var arena_button_label = $MarginContainer/VBoxContainer/Buttons/ArenaButton/ArenaButtonLabel
onready var leaderboard_label = $MarginContainer/VBoxContainer/LeaderboardPanel/VBoxContainer/LeaderboardLabel

func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		create_button_label.text = "CREATE"
		arena_button_label.text = "FIGHT"
		leaderboard_label.text = "Top players"
	Bridge.advertisement.show_banner()
	#Bridge.storage.delete("enabled_animals")
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	Bridge.advertisement.set_minimum_delay_between_interstitial(60)
	Bridge.advertisement.show_interstitial()
	Bridge.storage.get(["mix_scores", "enabled_animals"], funcref(self, "_on_storage_get_completed"))
	if  BackgroundMusic.playing == false and Global.mute == false:
		BackgroundMusic.play()
	score_label.text = str(Global.mix_scores)
	for i in range(Global.mixed_animals.size()):
		if Global.mixed_animals[i].name in Global.enabled_animals:
			Global.mixed_animals[i].enabled = true
	if Global.enabled_animals.size() > 0:
			arena_button.show()
	if Bridge.platform.id == "yandex":
		leaderbord_panel.show()
	var options
	match Bridge.platform.id:
		"yandex":
			options = {
				"leaderboardName": leaderboard_name,
				"includeUser": true,
				"quantityAround": 10,
				"quantityTop": 10
			}
	Bridge.leaderboard.get_entries(options , funcref(self, "_on_get_entries_completed"))

func _on_storage_get_completed(success, data):
	if success:
		if data[0] != null:
			Global.mix_scores = int(data[0])
			score_label.text = str(Global.mix_scores)
		else:
			print("No scores")		
		if data[1] != null:
			print(data[1])
			print(typeof(data[1]))
			var new_data = data[1].get_slice("[", 1)
			print("NewData: " + new_data)
			new_data = new_data.get_slice("]", 0)
			print("NewData: " + new_data)
			if ", " in new_data:
				Global.enabled_animals = new_data.split(", ")
			else:
				Global.enabled_animals = new_data.split("")
			print(Global.enabled_animals)
		else:
			print("No enabled animals")
		
			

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
	button_click.play()
	#Bridge.advertisement.show_interstitial()
	get_tree().change_scene(main_scene)


func _on_ArenaButton_pressed():
	button_click.play()
	#Bridge.advertisement.show_interstitial()
	get_tree().change_scene(arena_scene)


func _on_SoundButton_pressed():
	Global.mute = !Global.mute
	BackgroundMusic.playing = !Global.mute
	#AudioServer.set_bus_mute(bus_idx, mute)
	if Global.mute:
		sound_button.texture_normal = sound_off_texture
	else:
		sound_button.texture_normal = sound_on_texture
		
func _on_get_entries_completed(success, entries):
	print(success)
	print(entries.size())
	for i in entries.size():
		leaderbord_container.get_child(i).text = str(entries[i].rank) + ". " + str(entries[i].name) + " - " + str(entries[i].score)


func _on_YandexAds_banner_loaded() -> void:
	$YandexAds.show_banner()
