extends Node2D
@onready var potions: Panel = $CanvasLayer/Potions
@onready var training: Panel = $CanvasLayer/Training
@onready var train_1: Button = $CanvasLayer/Training/Train1
@onready var train_2: Button = $CanvasLayer/Training/Train2
@onready var train_3: Button = $CanvasLayer/Training/Train3
@onready var train_buttons=[train_1,train_2,train_3]
@onready var label_01: Label = $CanvasLayer/Training/Train1/Label
@onready var label_02: Label = $CanvasLayer/Training/Train2/Label
@onready var label_03: Label = $CanvasLayer/Training/Train3/Label
@onready var train_labels=[label_01,label_02,label_03]
@onready var potion_1: Button = $CanvasLayer/Potions/Potion1
@onready var potion_2: Button = $CanvasLayer/Potions/Potion2
@onready var potion_3: Button = $CanvasLayer/Potions/Potion3
@onready var potion_buttons=[potion_1,potion_2,potion_3]
@onready var label_1: Label = $CanvasLayer/Potions/Potion1/Label1
@onready var label_2: Label = $CanvasLayer/Potions/Potion2/Label2
@onready var label_3: Label = $CanvasLayer/Potions/Potion3/Label3
@onready var potion_labels=[label_1,label_2,label_3]
@onready var value_1: Label = $CanvasLayer/Potions/Potion1/Value1
@onready var description_1: Label = $CanvasLayer/description/Description1
@onready var value_2: Label = $CanvasLayer/Potions/Potion2/Value2
@onready var description_2: Label = $CanvasLayer/description/Description2
@onready var description_3: Label = $CanvasLayer/description/Description3
@onready var description_4: Label = $CanvasLayer/description/Description4
@onready var value_3: Label = $CanvasLayer/Potions/Potion3/Value3
@onready var descriptions=[description_1,description_2,description_3,description_4]
@onready var potion_values=[value_1,value_2,value_3]
@onready var potion_skin: AnimatedSprite2D = $CanvasLayer/Potions/Potion1/PotionSkin
@onready var potion_skin_2: AnimatedSprite2D = $CanvasLayer/Potions/Potion2/PotionSkin2
@onready var potion_skin_3: AnimatedSprite2D = $CanvasLayer/Potions/Potion3/PotionSkin3
@onready var potion_skins=[potion_skin,potion_skin_2,potion_skin_3]
@onready var water: Button = $CanvasLayer/Potions/Water
@onready var health_bar: ProgressBar = $CanvasLayer/Stats/HealthBar
@onready var description: Node2D = $CanvasLayer/description
@onready var health_value: Label = $CanvasLayer/Stats/HealthValue
@onready var war_drum: AudioStreamPlayer2D = $SFX/WarDrum
@onready var crowd_cheering: AudioStreamPlayer2D = $SFX/CrowdCheering
@onready var potion_popping: AudioStreamPlayer2D = $SFX/Potion_Popping
@onready var thunder: AudioStreamPlayer2D = $SFX/Thunder
@onready var sword_clash: AudioStreamPlayer2D = $SFX/SwordClash
@onready var mace_clash: AudioStreamPlayer2D = $SFX/MaceClash
@onready var spear_clash: AudioStreamPlayer2D = $SFX/SpearClash
@onready var bow_pull: AudioStreamPlayer2D = $SFX/BowPull
@onready var axe_clash: AudioStreamPlayer2D = $SFX/AxeClash
@onready var dash: AudioStreamPlayer2D = $SFX/Dash
@onready var bgm_1: AudioStreamPlayer2D = $Music/BGM1
@onready var boss_music: AudioStreamPlayer2D = $Music/BossMusic
@onready var button_sound: AudioStreamPlayer2D = $SFX/ButtonSound
@onready var color_filter: ColorRect = $CanvasLayer2/ColorFilter
@onready var stamina_bar: ProgressBar = $CanvasLayer/Stats/StaminaBar
@onready var boss_healthbar: ProgressBar = $CanvasLayer/BossHealthbar
@onready var crank_sound: AudioStreamPlayer2D = $SFX/CrankSound

var weapon=preload("res://scenes/items/Ground_item.tscn")
var sword_res=preload("res://resources/weapons/iron_sword/Iron_sword.tres")
var spear_res=preload("res://resources/weapons/spear/Spear.tres")
var mayan_res=preload("res://resources/weapons/mayan/Mayan.tres")
var bow_res=preload("res://resources/weapons/bow_and_arow_e/Bow.tres")
var axe_res=preload("res://resources/weapons/axe/axe.tres")
var weapon_resources=[sword_res,spear_res,mayan_res,bow_res,axe_res]
var brute_path=preload("res://resources/enemies/brute/Brute.tscn")
var swordman_path=preload("res://resources/enemies/swordsman/Swordsman.tscn")
var spearman_path=preload("res://resources/enemies/spearman/Spearman.tscn")
var melee_enemies=[brute_path,swordman_path,spearman_path]
var axeman_path=preload("res://resources/enemies/axemen/axemen.tscn")
var enemy_archer_path=preload("res://resources/enemies/archer/Archer.tscn")
var ranged_enemies=[enemy_archer_path,axeman_path]
var spawnpoints=[Vector2(-335,-170),Vector2(-45,-280),Vector2(250,-160),Vector2(375,100),Vector2(240,340),Vector2(-50,420),Vector2(-320,330)]
var defeat_scene=preload('res://scenes/lose.tscn')
var player_path=preload("res://resources/player/Player.tscn")
@onready var player: Player = $Player
var spawning=true
var enemy_list=Global.enemy_list[Global.wave]
var num=0
var phases=['fighting','potions','training']
var phase="fighting"
var training_choices=[]
var potion_choices=[]
var durability=20
var list_new_enemy=[]
func _ready() -> void:
	bgm_1.play()
	Global.sword_sound.connect(func():sword_clash.play())
	Global.mace_sound.connect(func():mace_clash.play())
	Global.losing.connect(func():lose_scene())
	Global.spear_sound.connect(func():spear_clash.play())
	Global.bow_pull.connect(func():bow_pull.play())
	Global.axe_sound.connect(func():axe_clash.play())
	Global.dash_sound.connect(func():dash.play())
	Global.thunder_sound.connect(func():thunder.play())
	Global.crank_sound.connect(func():crank_sound.play())
	potions.visible=false
	training.visible=false
	war_drum.play()
	for i in range(5):
		spawn_weapon()

func _process(delta: float) -> void:
	boss_healthbar.visible=Global.have_boss
	boss_healthbar.value=Global.boss_health
	color_filter.visible=Data.DEBUFFS['colorblind']['state']
	health_value.text=str(int(Global.player_health))
	stamina_bar.value=Global.stamina
	health_bar.value=Global.player_health
	match phase:
		"fighting":
			potions.visible=false
			training.visible=false
			description.visible=false
		"potions":
			description.visible=true
			potions.visible=true
			training.visible=false
			descriptions[3].visible=true
		"training":
			description.visible=true
			potions.visible=false
			training.visible=true
			descriptions[3].visible=false
func spawn_weapon():
	var ground_item:Ground_item = Ground_item.create(weapon_resources[randi_range(0,len(weapon_resources)-1)],durability)
	ground_item.global_position=Vector2(randi_range(-350,225),randi_range(-175,330))
	ground_item.weapon_type=ground_item.resource.name
	if ground_item.weapon_type=='axe':
		ground_item.scale=Vector2(1.5,1.5)
	add_child(ground_item)
	Global.weapon_num+=1

func spawn_enemies(type:String):
	var enemy=null
	if type=='normal':
		enemy=melee_enemies[randi_range(0,len(melee_enemies)-1)].instantiate()
	elif type=='archer':
		enemy=ranged_enemies[randi_range(0,1)].instantiate()
	enemy.global_position=spawnpoints[randi_range(0,len(spawnpoints)-1)]
	if player: enemy.target=player
	add_child(enemy)
	list_new_enemy.append(enemy)
	Global.enemy_count+=1


func _on_spawning_smoothener_timeout() -> void:
	#if not player:
		#var character=player_path.instantiate()
		#add_child(character)
	if spawning:
		spawn_enemies(enemy_list[num])
		num+=1
		if num==len(enemy_list):
			spawning=false
			num=0
			if Global.wave>=5:
				var a=list_new_enemy.filter(func(e): return is_instance_valid(e)).pick_random()
				a.cycle=Global.cycle_max
			list_new_enemy=[]
		queue_redraw()
	if Global.enemy_count<=0 and not spawning and phase=='fighting' and not Global.have_boss:
		Global.enemy_count=0
		phase='training'
		crowd_cheering.play()
		load_trains()

		
		
		


func _on_train_1_pressed() -> void:
	choose_train(0)
func _on_train_2_pressed() -> void:
	choose_train(1)
func _on_train_3_pressed() -> void:
	choose_train(2)
func load_potions():
	for potion in potion_skins:
		potion.play(str(randi_range(1,3)))
	potion_choices=[]
	while len(potion_choices)<3:
		var a=Data.DEBUFFS.keys()[randi()%len(Data.DEBUFFS)]
		if Data.DEBUFFS[a] not in potion_choices and Data.DEBUFFS[a]["state"]!=true:
			potion_choices.append(Data.DEBUFFS[a])
	for i in range(3):
		potion_labels[i].text=potion_choices[i]['name']
		potion_values[i].text="+"+str(potion_choices[i]['value']) +'HP'
		descriptions[i].text=potion_choices[i]['description']
		descriptions[i].global_position.x=potion_labels[i].global_position.x
	descriptions[3].text='Hydrate'+'\n'+'Can only take if'+'\n'+'health is morethan 15%'
func choose_potion(index):
	button_sound.play()
	potion_choices[index]["state"]=true
	if potion_choices[index]['name']=='Gambling':
		var available=[]
		for key in Data.DEBUFFS:
			if Data.DEBUFFS[key]["state"]!=true:
				available.append(key)
		if available.size()>0:
			var b=available[randi()%available.size()]
			Data.DEBUFFS[b]["state"]=true
			print("Gambling gave you: ", Data.DEBUFFS[b]["name"])
	Global.add_health.emit(potion_choices[index]["value"])
	start_new_wave()
func start_new_wave():
	phase='fighting'
	war_drum.play()
	spawning=true
	if Global.wave<5: Global.wave+=1
	enemy_list=Global.enemy_list[Global.wave]
func load_trains():
	training_choices=[]
	while len(training_choices)<3:
		var a=Data.BUFFS.keys()[randi()%len(Data.BUFFS)]
		if Data.BUFFS[a] not in training_choices and Data.BUFFS[a]["state"]!=true:
			training_choices.append(Data.BUFFS[a])
	for i in range(3):
		train_labels[i].text=training_choices[i]['name']+' '+'I'.repeat((training_choices[i]['level']+1)) if training_choices[i]['type']=='stat' else training_choices[i]['name'] 
		descriptions[i].text=training_choices[i]['description'] if training_choices[i]['type']!='stat' and training_choices[i]['name']!='Armor' else training_choices[i]['description']+str(training_choices[i]['value'][training_choices[i]['level']])+'%'
		descriptions[i].global_position.x=train_labels[i].global_position.x
func choose_train(index):
	button_sound.play()
	var type=training_choices[index]["type"]
	if type=='effect':
		training_choices[index]["state"]=true
	elif type=='stat':
		if training_choices[index]['name']=='Armor':
			Global.armor_level+=1
		var level=training_choices[index]['level']
		level+=1
		training_choices[index]['level']=level
		if level==3:
			training_choices[index]["state"]=true
		if training_choices[index]['name']!='Armor':
			var stat=training_choices[index]['stat']
			var a=player.attributes.get_(stat)
			a*=(1+training_choices[index]["value"][level-1]/100)
			player.attributes.set_(stat, a)
	potion_popping.play()
	phase='potions'
	load_potions()
	

func lose_scene():
	var i=defeat_scene.instantiate()
	add_child(i)
	Global.lose=true


func _on_potion_1_pressed() -> void:
	choose_potion(0)


func _on_potion_2_pressed() -> void:
	choose_potion(1)


func _on_potion_3_pressed() -> void:
	choose_potion(2)


func _on_water_pressed() -> void:
	if Global.player_health>=15:
		phase='fighting'
		spawning=true
		start_new_wave()


func _on_weapon_timer_timeout() -> void:
	print(Global.weapon_num)
	if Global.weapon_num<5:
		spawn_weapon()


func _on_cycle_timer_timeout() -> void:
	pass # Replace with function body.


func _on_boss_mobs_spawner_timeout() -> void:
	if Global.have_boss:
		spawn_enemies('normal')
		spawn_enemies('archer')
