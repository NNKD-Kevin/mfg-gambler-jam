extends Node2D

#labels and animations
@onready var color_rect: ColorRect = $ColorRect
@onready var darken: AnimationPlayer = $ColorRect/darken
@onready var silent: Label = $Silent
@onready var silent_a: AnimationPlayer = $Silent/silent_a
@onready var strength: Label = $Strength
@onready var strength_a: AnimationPlayer = $Strength/strength_a
@onready var enough: Label = $Enough
@onready var enough_a: AnimationPlayer = $Enough/enough_a
@onready var defeat: Label = $Defeat
@onready var defeat_a: AnimationPlayer = $Defeat/defeat_a
@onready var glory: Label = $Glory
@onready var button: Button = $Button

#timers
@onready var darken_t: Timer = $ColorRect/darken_t
@onready var silent_t: Timer = $Silent/silent_t
@onready var strength_t: Timer = $Strength/strength_t
@onready var enough_t: Timer = $Enough/enough_t
@onready var defeat_t: Timer = $Defeat/defeat_t
@onready var glory_t: Timer = $Glory/glory_t

func _ready() -> void:
	silent.visible = false
	strength.visible = false
	enough.visible = false
	defeat.visible = false
	glory.visible = false
	button.visible = false
	darken.play(lose_bad_darken)
	darken_t.start()
	
