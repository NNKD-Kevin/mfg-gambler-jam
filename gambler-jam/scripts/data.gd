extends Node

var DEBUFFS={
	"moonwalk":{"state":false,"value":40,"name":"Moonwalk",'description':'Makes you walk in reverse'},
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

var BUFFS={
	"speed":{'type':'stat','stat':'speed','level':0,"state":false,"value":[40,30,25],"name":"Speed",'description':'Raise your movement speed \n by '},
	"critical_damage":{'type':'stat','stat':'critical_damage_%','level':0,"state":false,"value":[40,30,25],"name":"Critical damage",'description':'Raise your critical damage \n by '},
	"damage":{'type':'stat','stat':'damage','level':0,"state":false,"value":[40,30,25],"name":"Melee damage",'description':'Raise your melee damage \n by '},
	"critical_chance":{'type':'stat','stat':'critical_chance','level':0,"state":false,"value":[40,30,25],"name":"Critical chance",'description':'Raise your critical chance by '},
	"throw_damage":{'type':'stat','stat':'throw_damage','level':0,"state":false,"value":[40,30,25],"name":"Throw damage",'description':'Raise your weapon throw\ndamage by '},
	"shoot_damage":{'type':'stat','stat':'shoot_damage','level':0,"state":false,"value":[40,30,25],"name":"Shoot damage",'description':'Raise your bow damage\nby '},
	"agility":{'type':'effect','state':false,'name':'Gymnastic','description':'Dashes go further'},
	"armor":{'type':'stat','state':false,'level':0,'value':[1,2,3],'name':'Armor','description':'Block the first '+str(Global.armor_level+1)+'\n hits every round'}
}
