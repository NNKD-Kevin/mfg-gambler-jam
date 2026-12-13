extends Node2D
#labels

@onready var dialogue: Label = $Dialogue
@onready var character: Label = $Character
@onready var moment: Label = $Moment
@onready var color_rect: ColorRect = $ColorRect
@onready var color_rect_2: ColorRect = $ColorRect2
@onready var color_rect_3: ColorRect = $ColorRect3
@onready var player: AnimatedSprite2D = $Player
@onready var soilder: AnimatedSprite2D = $Soilder
@onready var arena: Sprite2D = $Arena
@onready var skip: Button = $Skip
@onready var start: Label = $Start
@onready var start_2: Label = $Start_2
@onready var control: ColorRect = $Control
@onready var back: Button = $Control/Back
@onready var timers: Node = $Timers



#animation
@onready var darken: AnimationPlayer = $ColorRect/darken
@onready var dialogue_a: AnimationPlayer = $Dialogue/Dialogue_a
@onready var character_a: AnimationPlayer = $Character/Character_a
@onready var moment_a: AnimationPlayer = $Moment/Moment_a
@onready var open_1: AnimationPlayer = $ColorRect2/Open_1
@onready var open_2: AnimationPlayer = $ColorRect3/Open_2
@onready var soilder_a: AnimationPlayer = $Soilder/Soilder_a
@onready var start_a: AnimationPlayer = $Start/Start_a
@onready var start_2_a: AnimationPlayer = $Start_2/Start_2_a

#timers
@onready var timer: Timer = $Timers/Timer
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
@onready var timer_16: Timer = $Timers/Timer16
@onready var timer_17: Timer = $Timers/Timer17
@onready var timer_18: Timer = $Timers/Timer18
@onready var timer_19: Timer = $Timers/Timer19
@onready var timer_20: Timer = $Timers/Timer20
@onready var timer_21: Timer = $Timers/Timer21
@onready var timer_22: Timer = $Timers/Timer22
@onready var timer_23: Timer = $Timers/Timer23
@onready var timer_24: Timer = $Timers/Timer24
@onready var timer_25: Timer = $Timers/Timer25
@onready var timer_26: Timer = $Timers/Timer26
@onready var timer_27: Timer = $Timers/Timer27
@onready var timer_28: Timer = $Timers/Timer28

var TEXT_SPEED = 0.05
var MSG = ""
func speak():
	for i in range(MSG.length()):
		dialogue.text += MSG[i]
		await get_tree().create_timer(TEXT_SPEED).timeout

func _ready() -> void:
	control.hide()
	color_rect.show()
	player.hide()
	arena.hide()
	soilder.hide()
	dialogue.hide()
	color_rect_2.hide()
	color_rect_3.hide()
	character.hide()
	moment.hide()
	darken.play("darken")
	timer_26.start()
	skip.hide()
	start.hide()
	start_2.hide()

func _on_timer_timeout() -> void:
	dialogue.visible = true
	character.visible = true
	$Dialogue.text = ""
	MSG = " OI! WAKE UP, YOU FILTHY SLAVE!"
	$Character.text = " Guard"
	speak()
	timer_2.start()
	start.hide()
	start_2.hide()


func _on_timer_2_timeout() -> void:
	$Dialogue.text = ""
	MSG = " What's all the noise about?"
	$Character.text = " You"
	speak()
	timer_3.start()

func _on_timer_3_timeout() -> void:
	$Dialogue.text = ""
	MSG = " On your feet! You're coming with me."
	$Character.text = " Guard"
	speak()
	timer_4.start()


func _on_timer_4_timeout() -> void:
	$Dialogue.text = ""
	MSG = " Where to?"
	$Character.text = " You"
	speak()
	timer_5.start()

func _on_timer_5_timeout() -> void:
	$Dialogue.text = ""
	MSG = " You'll find out soon enough. Now MOVE!"
	$Character.text = " Guard"
	speak()
	timer_6.start()

func _on_timer_6_timeout() -> void:
	$Dialogue.text = ""
	MSG = " Do I have a choice?"
	$Character.text = " You"
	speak()
	timer_7.start()

func _on_timer_7_timeout() -> void:
	$Dialogue.text = ""
	MSG = " HA! You lost that privilege the moment you were 
	 dragged into this place."
	$Character.text = " Guard"
	speak()
	timer_8.start()


func _on_timer_8_timeout() -> void:
	dialogue.hide()
	character.hide()
	timer_9.start()

func _on_timer_9_timeout() -> void:
	moment.show()
	moment_a.play("flash")
	timer_10.start()


func _on_timer_10_timeout() -> void:
	moment.hide()
	color_rect_2.show()
	color_rect_3.show()
	arena.show()
	player.show()
	soilder.show()
	color_rect.hide()
	open_1.play("open")
	open_2.play("open")
	timer_11.start()

func _on_timer_11_timeout() -> void:
	dialogue.show()
	character.show()
	$Dialogue.text = ""
	MSG = " ...What is this place?"
	$Character.text = " You"
	speak()
	timer_12.start()
	
	
func _on_timer_12_timeout() -> void:
	$Dialogue.text = ""
	MSG = " The Colosseum! Where men fight, legends are 
	 born, and the weak are forgotten."
	$Character.text = " Guard"
	speak()
	timer_13.start()


func _on_timer_13_timeout() -> void:
	$Dialogue.text = ""
	MSG = " The King wishes to see you, fighter."
	$Character.text = " Guard"
	speak()
	timer_14.start()

func _on_timer_14_timeout() -> void:
	$Dialogue.text = ""
	MSG = " What does he want from me?"
	$Character.text = " You"
	speak()
	timer_15.start()

func _on_timer_15_timeout() -> void:
	$Dialogue.add_theme_font_size_override("font_size", 20)
	$Dialogue.text = ""
	MSG = " Entertainment, of course! Your task is simple: survive for as long as you can.
	 After each wave, the King shall grant you a potion to aid your survival."
	$Character.text = " Guard"
	speak()
	timer_16.start()

func _on_timer_16_timeout() -> void:
	$Dialogue.add_theme_font_size_override("font_size", 32)
	$Dialogue.text = ""
	MSG = " How generous."
	$Character.text = " You"
	speak()
	timer_17.start()

func _on_timer_17_timeout() -> void:
	$Dialogue.add_theme_font_size_override("font_size", 20)
	$Dialogue.text = ""
	MSG = " Don't be fooled. Every potion heals you, but also have some terrible 
	 side-effects that you have to endure"
	$Character.text = " Guard"
	speak()
	timer_18.start()

func _on_timer_18_timeout() -> void:
	$Dialogue.add_theme_font_size_override("font_size", 32)
	$Dialogue.text = ""
	MSG = " And those wheels above their heads?"
	$Character.text = " You"
	speak()
	timer_19.start()

func _on_timer_19_timeout() -> void:
	$Dialogue.add_theme_font_size_override("font_size", 20)
	$Dialogue.text = ""
	MSG = " The King's way of measuring danger. The further they turn, the deadlier the
	 fighter. Keep an eye on them, unless you fancy an early grave!"
	$Character.text = " Guard"
	speak()
	timer_20.start()

func _on_timer_20_timeout() -> void:
	$Dialogue.add_theme_font_size_override("font_size", 32)
	$Dialogue.text = ""
	MSG = " [The arena gates begin to open.]"
	$Character.text = ""
	speak()
	timer_21.start()

func _on_timer_21_timeout() -> void:
	$Dialogue.text = ""
	MSG = " Now, enough talk! SHOW THE KING WHAT YOU'RE
	 WORTH!"
	$Character.text = " Guard"
	speak()
	timer_22.start()


func _on_timer_22_timeout() -> void:
	dialogue.hide()
	character.hide()
	soilder.flip_h = false
	timer_23.start()


func _on_timer_23_timeout() -> void:
	soilder.play("run")
	soilder_a.play("run")
	timer_24.start()
	


func _on_timer_24_timeout() -> void:
	$Dialogue.text = ""
	$Character.text = " You"
	dialogue.show()
	character.show()
	MSG = " I'd better get ready now"
	speak()
	timer_25.start()


func _on_timer_25_timeout() -> void:
	dialogue.hide()
	character.hide()
	skip.hide()
	control.show()

func _on_skip_pressed() -> void:
	control.show()
	$Timers.queue_free()
	moment.hide()
	color_rect_2.hide()
	color_rect_3.hide()
	arena.show()
	player.show()
	soilder.hide()
	color_rect.hide()
	start.hide()
	start_2.hide()
	skip.hide()
	dialogue.hide()
	character.hide()

func _on_timer_26_timeout() -> void:
	skip.show()
	start.show()
	start_2.show()
	start_a.play("flash")
	start_2_a.play("flash")
	timer.start()
	


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/tests/arena_2.tscn")
	queue_free()
