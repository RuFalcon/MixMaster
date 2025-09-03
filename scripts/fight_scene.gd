extends Control

#export(Array, Resource) onready var mixed_animals

var warrior_scene = preload("res://scenes/warrior.tscn")
var enemy_warrior_scene = preload("res://scenes/enemy_warrior.tscn")
onready var warriors_container = $MarginContainer/VBoxContainer/Warriors
onready var enemies_container = $MarginContainer/VBoxContainer/Enemies
onready var banner_text = $MarginContainer/VBoxContainer/Banner/BannerText
onready var title = $MarginContainer/VBoxContainer/Title
onready var enemy_name = $MarginContainer/VBoxContainer/EnemyTitle

var choiced_warrior
var choiced_enemy
var target
var start_position
onready var tween = get_node("Tween")

var bus_idx = AudioServer.get_bus_index("Master")
var leaderboard_name = "mix"

onready var punch_sound = $PunchSound

func _ready():
	$YandexAds.load_banner()
	if Bridge.platform.language == "en":
		title.text = "Pick a fighter"
		banner_text.text = "Your move"
	Bridge.advertisement.show_banner()
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	enemy_name.text = Global.name_of_the_enemy
	for key in Global.choiced_images.keys():
		var warrior = warrior_scene.instance()
		warrior.animal_image = key
		warriors_container.add_child(warrior)
		tween.interpolate_property(warrior.get_node("Creature"), "rect_scale",
			Vector2(0, 0), Vector2(1, 1), 0.5,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
		tween.start()
		warrior.connect("warrior_choiced", self, "_on_warrior_choiced")
		warrior.connect("warrior_die", self, "check_gameover")
		var enemy = enemy_warrior_scene.instance()
		enemy.animal_image = Global.mixed_animals[rand_range(0, Global.mixed_animals.size())].main_image
		enemies_container.add_child(enemy)
		tween.interpolate_property(enemy.get_node("Creature"), "rect_scale",
			Vector2(0, 0), Vector2(1, 1), 0.5,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
		tween.start()
		enemy.connect("enemy_hurt", self, "_on_enemy_hurt")
		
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

func _on_warrior_choiced(warrior):
	if Bridge.platform.language == "ru":
		title.text = "Выберите цель"
	if Bridge.platform.language == "en":
		title.text = "Select a target"
	choiced_warrior = warrior
	start_position = choiced_warrior.get_global_position()
	for war in warriors_container.get_children():
		if war != choiced_warrior:
			war.modulate.a = 0.5
			war.get_node("ProgressBar").show()
			tween.interpolate_property(war.get_node("Creature"), "rect_scale",
					war.get_node("Creature").rect_scale, Vector2(1, 1), 0.5,
					Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
			tween.start()
	tween.interpolate_property(choiced_warrior.get_node("Creature"), "rect_scale",
			Vector2(1, 1), Vector2(1.3, 1.3), 0.5,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	choiced_warrior.modulate.a = 1
	choiced_warrior.get_node("ProgressBar").hide()
	enemies_enabled()
	
func check_gameover():
	yield(get_tree().create_timer(0.5), "timeout")
	var warriors_array = warriors_container.get_children()
	if warriors_array.size() <= 0:
		Global.win_streak = 0
		Global.choiced_images = {}
		Bridge.advertisement.show_interstitial()
		get_tree().change_scene("res://scenes/loose_scene.tscn")
	
func _on_enemy_hurt(enemy_target):
	enemy_target.enemy_hurt()
	for warrior in warriors_container.get_children():
		warrior.get_node("Creature").disabled = true
	target = enemy_target.get_global_position()
	tween.interpolate_property(choiced_warrior.get_node("Creature"), "rect_global_position",
		choiced_warrior.rect_global_position, target, 0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.5), "timeout")
	punch_sound.play()
	tween.interpolate_property(choiced_warrior.get_node("Creature"), "rect_global_position",
		choiced_warrior.rect_global_position, start_position, 1,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	enemies_disabled()
	tween.interpolate_property(choiced_warrior.get_node("Creature"), "rect_scale",
			Vector2(1.3, 1.3), Vector2(1, 1), 0.5,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	for war in warriors_container.get_children():
		war.modulate.a = 1
	choiced_warrior.get_node("ProgressBar").show()
	if Bridge.platform.language == "ru":
		banner_text.text = "Ход противника"
	if Bridge.platform.language == "en":
		banner_text.text = "Enemy move"
	title.text = ""
	yield(get_tree().create_timer(1), "timeout")
	enemy_turn()
	


func enemies_enabled():
	for enemy in enemies_container.get_children():
		enemy.get_node("Creature").disabled = false
		
func enemies_disabled():
	for enemy in enemies_container.get_children():
		enemy.get_node("Creature").disabled = true
		
func enemy_turn():
	var enemies_array = enemies_container.get_children()
	if enemies_array.size() > 0:
		var warriors_array = warriors_container.get_children()
		for warrior in warriors_array:
			warrior.get_node("Creature").disabled = true
		var random_warrior = warriors_array[rand_range(0, warriors_array.size())]
		var random_enemy = enemies_array[rand_range(0, enemies_array.size())]
		target = random_warrior.get_global_position()
		choiced_enemy = random_enemy
		random_enemy.get_node("ProgressBar").hide()
		start_position = choiced_enemy.get_global_position()
		tween.interpolate_property(choiced_enemy.get_node("Creature"), "rect_global_position",
			choiced_enemy.rect_global_position, target, 0.5,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
		tween.start()
		yield(get_tree().create_timer(0.5), "timeout")
		punch_sound.play()
		random_warrior.warrior_hurt()
		tween.interpolate_property(choiced_enemy.get_node("Creature"), "rect_global_position",
			target, start_position, 1,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
		tween.start()
		yield(get_tree().create_timer(0.5), "timeout")
		random_enemy.get_node("ProgressBar").show()
		if Bridge.platform.language == "ru":
			banner_text.text = "Ваш ход"
			title.text = "Выберите бойца"
		if Bridge.platform.language == "en":
			title.text = "Pick a fighter"
			banner_text.text = "Your move"
		if warriors_container.get_children().size() > 0:
			for warrior in warriors_container.get_children():
				warrior.get_node("Creature").disabled = false
	else:
		Global.win_streak += 1
		Global.mix_scores += 100
		Bridge.storage.set("mix_scores", Global.mix_scores, funcref(self, "_on_storage_set_completed"))
		var options
		match Bridge.platform.id:
			"yandex":
				options = {
					"leaderboardName": leaderboard_name,
					"score": Global.mix_scores
				}
		Bridge.leaderboard.set_score(options)
		Global.choiced_images = {}
		Bridge.advertisement.show_interstitial()
		get_tree().change_scene("res://scenes/victory_scene.tscn")

func _on_storage_set_completed(success):
	print("On Storage Set Completed, success: ", success)


func _on_YandexAds_banner_loaded() -> void:
	$YandexAds.show_banner()
