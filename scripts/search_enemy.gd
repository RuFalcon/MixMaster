extends Control

onready var enemy_name = $EnemyName
onready var candy = $Candy
onready var title = $Title

var rotation_speed = 1.5
var degrees_per_second = 360.0

var bus_idx = AudioServer.get_bus_index("Master")

onready var enemy_search_timer = $EnemySearchTimer

func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		title.text = "Searching for the enemy"
	Bridge.advertisement.show_banner()
	BackgroundMusic.stop()
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	randomize()
	Global.names.shuffle()
	Global.name_of_the_enemy  = Global.names[rand_range(0, Global.names.size())]
	enemy_name.text = Global.name_of_the_enemy
	enemy_search_timer.wait_time = rand_range(0.8, 1.2)
	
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
	
func _process(delta):
	candy.rotate(delta * deg2rad(degrees_per_second))


func _on_EnemySearchTimer_timeout():
	if Bridge.platform.language == "ru":
		title.text = "Противник найден"
	if Bridge.platform.language == "en":
		title.text = "Enemy found"
	candy.hide()
	enemy_name.show()


func _on_RedirectTimer_timeout():
	if Bridge.platform.id != "vk":
		Bridge.advertisement.show_interstitial()
	get_tree().change_scene("res://scenes/fight_scene.tscn")


func _on_YandexAds_banner_failed_to_load(error_code) -> void:
	$YandexAds.show_banner()
