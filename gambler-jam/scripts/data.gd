extends Node

var DEBUFFS={
	"moonwalk":{"state":false,"value":40,"name":"Moonwalk",'description':'Makes you walk \nin reverse'},
	'directionless':{"state":false,'value':65,"name":"Directionless",'description':'Swap your horizontal \nand vertical movements'},
	'joint_dislocation':{"state":false,"value":33,"name":"Joint Dislocation",'description':"You run using IJKL\n instead of WASD"},
	'crippled':{"state":false,"value":50,"name":"Crippled","description":"You cannot run anymore.\n Your roll cooldown\n is halved"},
	'short_sight':{"state":false,"value":30,"name":"Short Sight","description":"Your vision shrinks"},
	'restless':{"state":false,"value":40,"name":"Restless","description":"You cannot stop walking"},
	'gambling':{"state":false,"value":60,"name":"Gambling","description":"Receive a random debuff"},
	'slippery_hands':{"state":false,'value':50,'name':"Slippery Hands",'description':"Every 10 seconds,\n there is 25% chance\n for you to drop wepons"}
}

var BUFFS={
	"speed":{'type':'stat','stat':'speed','level':0,"state":false,"value":[50,33.34,25],"name":"Speed",'description':'up to level'},
	"critical_damage":{'type':'stat','stat':'critical_damage_%','level':0,"state":false,"value":[50,33.34,25],"name":"Critical damage",'description':'up to level'},
	"damage":{'type':'stat','stat':'damage','level':0,"state":false,"value":[50,33.34,25],"name":"Melee damage",'description':'up to level'},
	"critical_chance":{'type':'stat','stat':'critical_chance','level':0,"state":false,"value":[50,33.34,25],"name":"Critical chance",'description':'up to level'},
	"throw_damage":{'type':'stat','stat':'throw_damage','level':0,"state":false,"value":[50,33.34,25],"name":"Throw damage",'description':'up to level'},
	"shoot_damage":{'type':'stat','stat':'shoot_damage','level':0,"state":false,"value":[50,33.34,25],"name":"shoot damage",'description':'up to level'},
	"agility":{'type':'effect','state':false,'name':'Gymnastic','description':'Dashes go further'}
}
