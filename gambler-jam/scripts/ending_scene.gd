extends Node2D

#Sprite
@onready var slave: AnimatedSprite2D = $Slave
@onready var athena: AnimatedSprite2D = $Athena


#animations
@onready var slave_a: AnimationPlayer = $Slave/Slave_a
@onready var animation_player: AnimationPlayer = $Curtain/AnimationPlayer
@onready var angels_a: AnimationPlayer = $Angels/Angels_a
@onready var heaven_a: AnimationPlayer = $Heaven/Heaven_a
@onready var reflection_a: AnimationPlayer = $Reflection/reflection_a
@onready var show: AnimationPlayer = $Chain/show
@onready var athena_a: AnimationPlayer = $Athena/Athena_a

#Labels
@onready var dialogue: Label = $Dialogue
@onready var character: Label = $Character
@onready var curtain: ColorRect = $Curtain
@onready var angels: Label = $Angels
@onready var heaven: Label = $Heaven
@onready var reflection: Label = $Reflection
@onready var panel: Panel = $Panel
@onready var chain: Label = $Chain
@onready var color_rect_2: ColorRect = $ColorRect2
@onready var clouds: Sprite2D = $Clouds
@onready var button: Button = $Panel/Button

#timers
@onready var timer_1: Timer = $Timers/Timer1
@onready var timer_2: Timer = $Timers/Timer2
@onready var timer_3: Timer = $Timers/Timer3
@onready var timer_4: Timer = $Timers/Timer4
@onready var timer_5: Timer = $Timers/Timer5
@onready var timer_6: Timer = $Timers/Timer6
@onready var timer_7: Timer = $Timers/Timer7
@onready var timer_8: Timer = $Timers/Timer8
@onready var timer_9: Timer = $Timers/Timer9
@onready var timer_10: Timer = $Timers/Timer10
@onready var timer_11: Timer = $Timers/Timer11
@onready var timer_12: Timer = $Timers/Timer12
@onready var timer_13: Timer = $Timers/Timer13
@onready var timer_14: Timer = $Timers/Timer14
@onready var timer_15: Timer = $Timers/Timer15
@onready var heaven_t: Timer = $Timers/heaven_t
@onready var angels_t: Timer = $Timers/angels_t
@onready var reflection_t: Timer = $Timers/reflection_t
@onready var timer_16: Timer = $Timers/Timer16
@onready var timer_17: Timer = $Timers/Timer17

#sounds
@onready var phonk: AudioStreamPlayer2D = $Phonk


var TEXT_SPEED = 0.05
var MSG = ""
func speak():
	for i in range(MSG.length()):
		dialogue.text += MSG[i]
		await get_tree().create_timer(TEXT_SPEED).timeout
func _ready() -> void:
	$Athena.scale = Vector2(2,2)
	phonk.play()
	panel.visible = false
	reflection.visible = false
	angels.visible = false
	heaven.visible = false
	dialogue.visible = false
	character.visible = false
	curtain.visible = true
	heaven.visible = false
	angels.visible = true
	chain.visible = false
	angels_a.play("flash")
	angels_t.start()
	
func _on_angels_t_timeout() -> void:
	angels.visible = false
	heaven.visible = true
	heaven_a.play("flash")
	heaven_t.start()
	
func _on_heaven_t_timeout() -> void:
	heaven.visible = false
	animation_player.play("lighten")
	timer_13.start()
	

func _on_timer_13_timeout() -> void:
	$Athena.scale = Vector2(2,2)
	$Slave.scale = Vector2(5,5)
	slave.visible = true
	dialogue.visible = true
	character.visible = true
	athena_a.play("enlarge")
	$Character.text = " Athena"
	
	MSG = " Mortal... step forward. You stand before the heavens, having accomplished what no man has ever dared."
	dialogue.text=""
	speak()
	timer_1.start()



func _on_timer_1_timeout() -> void:
	athena_a.play("diminish")
	slave_a.play("enlarge")
	$Character.text = " You"
	$Dialogue.text = ""
	MSG = " My Goddess... I merely fought for my freedom."
	speak()
	timer_2.start()


func _on_timer_2_timeout() -> void:
	athena_a.play("enlarge")
	slave_a.play("diminish")
	$Character.text = " Athena"
	$Dialogue.text = ""
	MSG = " Merely? You challenged Zeus himself in the Colosseum and emerged victorious! Even the heavens trembled at your strength!"
	speak()
	timer_3.start()

func _on_timer_3_timeout() -> void:
	athena_a.play("diminish")
	slave_a.play("enlarge")
	$Character.text = " You"
	$Dialogue.text = ""
	MSG = " It was not strength alone, my lord. It was my will to live as a free man."
	speak()
	timer_4.start()

func _on_timer_4_timeout() -> void:
	athena_a.play("enlarge")
	slave_a.play("diminish")
	$Character.text = " Athena"
	$Dialogue.text = ""
	MSG = " Hahaha! Such courage deserves a reward beyond mortal dreams."
	speak()
	timer_5.start()


func _on_timer_5_timeout() -> void:
	athena_a.play("diminish")
	slave_a.play("enlarge")
	$Character.text = " You"
	$Dialogue.text = ""
	MSG = " What would you grant me, my lord?"
	speak()
	timer_6.start()


func _on_timer_6_timeout() -> void:
	athena_a.play("enlarge")
	slave_a.play("diminish")
	$Character.text = " Athena"
	$Dialogue.text = ""
	MSG = " Gold, enough to last you a lifetime, and a vast piece of land beyond the borders of Rome."
	speak()
	timer_7.start()

func _on_timer_7_timeout() -> void:
	athena_a.play("diminish")
	slave_a.play("enlarge")
	$Character.text = " You"
	$Dialogue.text = ""
	MSG = " Land? For me?"
	speak()
	timer_8.start()

func _on_timer_8_timeout() -> void:
	athena_a.play("enlarge")
	slave_a.play("diminish")
	$Character.text = " Athena"
	$Dialogue.text = ""
	MSG = " Indeed! There, you shall build a home, cultivate the earth, and live free from chains and masters."
	speak()
	timer_9.start()


func _on_timer_9_timeout() -> void:
	athena_a.play("diminish")
	slave_a.play("enlarge")
	$Character.text = " You"
	$Dialogue.text = ""
	MSG = " I... I have no words, my lord."
	speak()
	timer_10.start()


func _on_timer_10_timeout() -> void:
	athena_a.play("enlarge")
	slave_a.play("diminish")
	$Character.text = " Athena"
	$Dialogue.text = ""
	MSG = " Then let your new life speak for you. Go forth, champion. Your days of suffering are over!"
	speak()
	timer_11.start()

func _on_timer_11_timeout() -> void:
	athena_a.play("diminish")
	slave_a.play("enlarge")
	$Character.text = " You"
	$Dialogue.text = ""
	MSG = " Thank you, my lord. I shall never forget this blessing."
	speak()
	timer_12.start()

func _on_timer_12_timeout() -> void:
	athena_a.play("enlarge")
	slave_a.play("diminish")
	$Character.text = " Athena"
	$Dialogue.text = ""
	MSG = " Remember, mortal. You were once a slave, but now you are the master of your own destiny!"
	speak()
	timer_14.start()



func _on_timer_14_timeout() -> void:
	animation_player.play("curtain")
	timer_15.start()


func _on_timer_15_timeout() -> void:
	reflection.visible = true
	reflection_a.play("show")
	reflection_t.start()

func _on_reflection_t_timeout() -> void:
	chain.visible = true
	$Chain.text = "From a life bound by chains to a destiny written among the stars"
	show.play("show")
	timer_16.start()
	

func _on_timer_16_timeout() -> void:
	$Chain.text = "You have finally claimed the freedom you deserve."
	show.play("show")
	timer_17.start()
	
func _on_timer_17_timeout() -> void:
	chain.visible = false
	reflection.visible = false
	panel.visible = true
	$Panel/Button.move_to_front()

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
