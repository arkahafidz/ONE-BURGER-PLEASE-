extends Node

signal order_stack_triggered(item: String)
signal beep
signal stars_signal

@onready var win_sfx = preload("res://sfx/floraphonic-violin-win-5-185128.mp3")
@onready var lose_sfx = preload("res://sfx/floraphonic-violin-lose-4-185125.mp3")

var score = 0
var stars = 3
var is_lose = false
var is_win = false

func _physics_process(delta: float) -> void:
	if stars > 5:
		stars = 5
	elif stars < 0:
		stars = 0

func check_win_lose() -> void:
	if score >= 10:
		get_tree().change_scene_to_file("res://win_lose.tscn")
		is_win = true
		is_lose = false
		play_sfx(win_sfx)
	elif stars <= 0:
		get_tree().change_scene_to_file("res://win_lose.tscn")
		is_win = false
		is_lose= true
		play_sfx(lose_sfx)
		
func play_sfx(sfx: AudioStream) -> void:
	if sfx == null:
		return
	var sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = sfx
	add_child(sfx_player)
	sfx_player.play()
	
	sfx_player.finished.connect(sfx_player.queue_free)
	
func reset_var() -> void:
	var score = 0
	var stars = 3
	var is_lose = false
	var is_win = false
