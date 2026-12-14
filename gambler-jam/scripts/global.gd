extends Node
var level = 1
var wave=1
var lose=false
var enemy_count=0
var player_health=100
var player_weapon_durability=0
var weapon_num=0
var cycle_max=0
var armor_level=0
var armor_left=0
var affect_by_long_range=true
var stamina=5
var born_boss=false
var have_boss=false

signal losing
signal add_health(value)
signal sword_sound
signal mace_sound
signal spear_sound
signal bow_pull
signal dash_sound
signal axe_sound
var enemy_list={
	1:['normal'],
	2:['normal','normal','normal','normal','normal'],
	3:['archer','archer','normal'],
	4:['archer','archer','normal','normal','normal'],
	5:['normal','normal','normal','normal','normal','archer','archer','archer','archer','archer','archer'],
	6:['normal','normal','normal','normal','normal','archer','archer','archer','archer','archer','archer','normal']
}


func _process(delta: float) -> void:
	stamina=min(5,stamina+0.5*delta)
