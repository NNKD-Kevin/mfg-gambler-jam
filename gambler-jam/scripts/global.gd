extends Node
var level = 1
var wave=1
var lose=false
signal losing
var enemy_count=0
var player_health=100
var enemy_list={
	1:['normal','normal','normal','normal'],
	2:['normal','normal','normal','normal','normal'],
	3:['archer','archer'],
	4:['archer','archer','normal','normal'],
	5:['normal','normal','normal','normal','normal','archer','archer','archer','archer','archer','archer'],
}
