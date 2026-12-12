extends Control

@onready var background: Sprite2D = $Background
@onready var colourwall: ColorRect = $Colourwall
@onready var title: Label = $Title
@onready var play: Button = $VBoxContainer/Play
@onready var settings: Button = $VBoxContainer/Settings
@onready var quit: Button = $VBoxContainer/Quit
@onready var option: ColorRect = $Settings
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var control: ColorRect = $Control
@onready var bgm: AudioStreamPlayer2D = $BGM

var scene = preload("res://scenes/starting_scene.tscn").instantiate()

var x = 0
func _ready() -> void:
	option.visible = false
	background.visible = true
	colourwall.visible = true
	title.visible = true
	v_box_container.visible = true
	control.visible = false
	if x == 0:
		bgm.play()
		x +=1
	


func _on_play_pressed() -> void:
	#bgm.stop()
	get_tree().root.add_child(scene)


func _on_settings_pressed() -> void:
	option.visible = true
	title.visible = false
	v_box_container.visible = false


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	_ready()


func _on_controls_pressed() -> void:
	control.visible = true
	option.visible = false
