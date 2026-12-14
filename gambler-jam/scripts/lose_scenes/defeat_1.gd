extends CanvasLayer

#labels 
@onready var color_rect: ColorRect = $ColorRect
@onready var silent: Label = $Silent
@onready var strength: Label = $Strength
@onready var enough: Label = $Enough
@onready var defeat: Label = $Defeat
@onready var glory: Label = $Glory
@onready var button: Button = $Replay
@onready var skip: Button = $Skip

#animation 
@onready var darken: AnimationPlayer = $ColorRect/darken
@onready var silent_a: AnimationPlayer = $Silent/silent_a
@onready var strength_a: AnimationPlayer = $Strength/strength_a
@onready var enough_a: AnimationPlayer = $Enough/enough_a
@onready var defeat_a: AnimationPlayer = $Defeat/defeat_a



#timers
@onready var darken_t: Timer = $ColorRect/darken_t
@onready var silent_t: Timer = $Silent/silent_t
@onready var strength_t: Timer = $Strength/strength_t
@onready var enough_t: Timer = $Enough/enough_t
@onready var defeat_t: Timer = $Defeat/defeat_t
@onready var glory_t: Timer = $Glory/glory_t
#sounds
@onready var heartbeat: AudioStreamPlayer2D = $Sound/Heartbeat
@onready var riser_boom: AudioStreamPlayer2D = $"Sound/Riser Boom"
@onready var drone: AudioStreamPlayer2D = $Sound/Drone



func _ready() -> void:
	$Defeat.add_theme_color_override("font_color", Color.BLACK)
	silent.visible = false
	strength.visible = false
	enough.visible = false
	defeat.visible = false
	glory.visible = false
	button.visible = false
	darken.play("lose_bad_darken")
	darken_t.start()
	drone.play()
	
func _on_darken_t_timeout() -> void:
	silent.visible = true
	silent_a.play("silent")
	silent_t.start()
	riser_boom.play()
	
func _on_silent_t_timeout() -> void:
	strength.visible = true
	strength_a.play("strength")
	strength_t.start()

func _on_strength_t_timeout() -> void:
	enough.visible = true
	enough_a.play("enough")
	enough_t.start()
	
func _on_enough_t_timeout() -> void:
	defeat.visible = true
	defeat_a.play("defeat")
	defeat_t.start()
	heartbeat.play()
func _on_defeat_t_timeout() -> void:
	glory.visible = true
	glory_t.start()

func _on_glory_t_timeout() -> void:
	button.visible = true
	skip.visible = false


func _on_skip_pressed() -> void:
	silent.visible = false
	strength.visible = false
	enough.visible = false
	silent_t.stop()
	strength_t.stop()
	enough_t.stop()
	heartbeat.play()
	riser_boom.stop()
	darken_t.stop()
	defeat.visible = true
	$Defeat.add_theme_color_override("font_color", Color.html("A41720"))
	$ColorRect.add_theme_color_override("font_color", Color.BLACK)
	glory.visible = true
	button.visible = true
	skip.visible = false


func _on_replay_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	Global.level = 1
	Global.wave=1
	Global.lose=false
	Global.enemy_count=0
	Global.player_health=100
	Global.player_weapon_durability=0
	Global.weapon_num=0
	Global.cycle_max=0
	Global.armor_level=0
	Global.armor_left=0
	Global.affect_by_long_range=true
	Global.stamina=5
	Global.born_boss=false
	Global.have_boss=false
