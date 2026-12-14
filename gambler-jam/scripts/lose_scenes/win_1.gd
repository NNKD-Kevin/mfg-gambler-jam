extends Node2D
#label
@onready var color_rect: ColorRect = $ColorRect
@onready var fallen: Label = $fallen
@onready var empire: Label = $empire
@onready var might: Label = $might
@onready var rome: Label = $rome
@onready var victory: Label = $victory
@onready var triumph: Label = $triumph
@onready var button: Button = $Button
@onready var skip: Button = $Skip


#animations
@onready var darken: AnimationPlayer = $ColorRect/darken
@onready var fallen_a: AnimationPlayer = $fallen/fallen_a
@onready var empire_a: AnimationPlayer = $empire/empire_a
@onready var might_a: AnimationPlayer = $might/might_a
@onready var rome_a: AnimationPlayer = $rome/rome_a
@onready var victory_a: AnimationPlayer = $victory/victory_a

#timers
@onready var darken_t: Timer = $ColorRect/darken_t
@onready var fallen_t: Timer = $fallen/fallen_t
@onready var empire_t: Timer = $empire/empire_t
@onready var might_t: Timer = $might/might_t
@onready var rome_t: Timer = $rome/rome_t
@onready var victory_t: Timer = $victory/victory_t
@onready var triumph_t: Timer = $triumph/triumph_t

#sounds
@onready var trumpet: AudioStreamPlayer2D = $Sounds/Trumpet
@onready var drums: AudioStreamPlayer2D = $Sounds/Drums
@onready var transition: AudioStreamPlayer2D = $Sounds/Transition
@onready var applause: AudioStreamPlayer2D = $Sounds/Applause

func _ready() -> void:
	$rome.add_theme_color_override("font_color", Color.WHITE)
	$victory.add_theme_color_override("font_color", Color.WHITE)
	fallen.visible = false
	empire.visible = false
	might.visible = false
	rome.visible = false
	victory.visible = false
	triumph.visible = false
	button.visible = false
	skip.visible = true
	darken.play("darken")
	darken_t.start()
	transition.play()

func _on_darken_t_timeout() -> void:
	fallen.visible = true
	fallen_a.play("fallen")
	fallen_t.start()
	drums.play()

func _on_fallen_t_timeout() -> void:
	empire.visible = true
	empire_a.play("empire")
	empire_t.start()

func _on_empire_t_timeout() -> void:
	might.visible = true
	might_a.play("might")
	might_t.start()
	
func _on_might_t_timeout() -> void:
	rome.visible = true
	rome_a.play("rome")
	rome_t.start()
	applause.play()

func _on_rome_t_timeout() -> void:
	trumpet.play()
	victory.visible = true
	victory_a.play("victory")
	victory_t.start()

func _on_victory_t_timeout() -> void:
	triumph.visible = true
	triumph_t.start()
	
func _on_triumph_t_timeout() -> void:
	button.visible = true
	


func _on_skip_pressed() -> void:
	fallen.visible = false
	$victory.add_theme_color_override("font_color", Color.html("D4Af37"))
	empire.visible = false
	might.visible = false
	rome.visible = false
	victory.visible = true
	triumph.visible = true
	button.visible = true
	fallen_t.stop()
	empire_t.stop()
	might_t.stop()
	rome_t.stop()
	victory_t.stop()
	triumph_t.stop()
	applause.stop()
	transition.stop()
	trumpet.play()
	drums.stop()
	skip.visible = false
	darken_t.stop()
	


func _on_button_pressed() -> void:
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
