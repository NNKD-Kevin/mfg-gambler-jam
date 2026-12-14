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
	Data.DEBUFFS={
	"moonwalk":{"state":false,"value":50,"name":"Moonwalk",'description':'Makes you walk in reverse'},
	'directionless':{"state":false,'value':65,"name":"Directionless",'description':'Swap your horizontal and vertical movements'},
	'joint_dislocation':{"state":false,"value":33,"name":"Joint Dislocation",'description':"You run using IJKL instead of WASD"},
	'crippled':{"state":false,"value":50,"name":"Crippled","description":"You cannot run anymore. Your roll cooldown is halved"},
	'short_sight':{"state":false,"value":30,"name":"Short Sight","description":"Your vision shrinks"},
	'restless':{"state":false,"value":40,"name":"Restless","description":"Cannot stop walking"},
	'gambling':{"state":false,"value":60,"name":"Gambling","description":"Receive a random debuff"},
	'slippery_hands':{"state":false,'value':25,'name':"Slippery Hands",'description':"Every 10 seconds,\n there is 25% chance\n for you to drop wepons"},
	'bad_aim':{'state':false,'value':35,'name':'Bad Aim','description':'Your ranged attacks \n may be tilted'},
	'nauseous':{'state':false,'value':40,'name':'Nauseous','description':'Cannot walk straight'},
	'colorblind':{'state':false,'value':15,'name':'Colorblind','description':'The world looks...\n less beautiful ?'}
	}

	Data.BUFFS={
	"speed":{'type':'stat','stat':'speed','level':0,"state":false,"value":[25,30,50],"name":"Speed",'description':'Raise your movement speed \n by '},
	"critical_damage":{'type':'stat','stat':'critical_damage_%','level':0,"state":false,"value":[25,30,50],"name":"Critical damage",'description':'Raise your critical damage \n by '},
	"damage":{'type':'stat','stat':'damage','level':0,"state":false,"value":[25,30,50],"name":"Melee damage",'description':'Raise your melee damage \n by '},
	"critical_chance":{'type':'stat','stat':'critical_chance','level':0,"state":false,"value":[25,30,50],"name":"Critical chance",'description':'Raise your critical chance by '},
	"throw_damage":{'type':'stat','stat':'throw_damage','level':0,"state":false,"value":[25,30,50],"name":"Throw damage",'description':'Raise your weapon throw\ndamage by '},
	"shoot_damage":{'type':'stat','stat':'shoot_damage','level':0,"state":false,"value":[25,30,50],"name":"Shoot damage",'description':'Raise your bow damage\nby '},
	"agility":{'type':'effect','state':false,'name':'Gymnastic','description':'Dashes go further'},
	"armor":{'type':'stat','state':false,'level':0,'value':[1,2,3],'name':'Armor','description':'Block the first '+str(Global.armor_level+1)+'\n hits every round'}
	}
