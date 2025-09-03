extends VBoxContainer

signal enemy_hurt(enemy)

export(Texture) onready var animal_image
onready var creature = $Creature
onready var progress_bar = $ProgressBar
onready var animation_player = $AnimationPlayer

var health = 100

onready var tween = get_node("Tween")

func _ready():
	creature.texture_normal = animal_image
	creature.texture_disabled = animal_image
	progress_bar.value = health

func _on_Creature_pressed():
	emit_signal("enemy_hurt", self)

		
func enemy_hurt():
	yield(get_tree().create_timer(0.5), "timeout")
	var damage = rand_range(26, 75)
	health -= int(damage)
	animation_player.play("hurt")
	tween.interpolate_property(progress_bar, "value",
		progress_bar.value, health,  0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.1), "timeout")
	if health <= 0:
		queue_free()
	
