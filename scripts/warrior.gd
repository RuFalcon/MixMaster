extends VBoxContainer

signal warrior_choiced(warrior)
signal warrior_die

export(Texture) onready var animal_image
onready var creature = $Creature
onready var progress_bar = $ProgressBar
var choiced: bool = false

var health = 100

onready var tween = get_node("Tween")
onready var animation_player = $AnimationPlayer

func _ready():
	creature.texture_normal = animal_image
	progress_bar.value = health
	
func warrior_hurt():
	var damage = rand_range(26, 50)
	health -= int(damage) + (Global.win_streak * 5)
	animation_player.play("hurt")
	tween.interpolate_property(progress_bar, "value",
		progress_bar.value, health,  0.5,
		Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()
	yield(get_tree().create_timer(0.1), "timeout")
	if health <= 0:
		queue_free()
		emit_signal("warrior_die")

func _on_Creature_pressed():
	emit_signal("warrior_choiced", self)
