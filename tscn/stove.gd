extends Area2D

@onready var pg_stove: ProgressBar = $ProgressBar

var has_beef: bool = false
var is_cooked: bool = false
var cook_dur: float = 3.0
var burn_dur: float = 5.0
var is_burnt: bool = false
var id: int = 0

@onready var cooking_sfx = preload("res://sfx/justsomesounds-cooking-sound-442650.mp3")
@onready var bell_sfx = preload("res://sfx/soundreality-bell-sound-effect-613873.mp3")

func play_sfx(sfx: AudioStream) -> void:
	if sfx == null:
		return
	var sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = sfx
	add_child(sfx_player)
	sfx_player.play()
	
	sfx_player.finished.connect(sfx_player.queue_free)

func start_cook() -> void:
	if has_beef or is_cooked:
		return
		
	id += 1
	var curr_s: int = id
		
	has_beef = true
	is_cooked = false
	is_burnt = false
	pg_stove.modulate = Color.WHITE
	pg_stove.value = 0
	pg_stove.visible = true
	
	play_sfx(cooking_sfx)
	var tween = create_tween()
	tween.tween_property(pg_stove, "value", 100.0, cook_dur)
	await tween.finished
	
	if not is_instance_valid(self):
		return
	
	pg_stove.visible = true
	pg_stove.modulate = Color.RED
	is_cooked = true
	print("cooked")
	play_sfx(bell_sfx)
	
	await get_tree().create_timer(burn_dur).timeout
	if not is_instance_valid(self) or curr_s != id or not has_beef or not is_cooked:
		return
	
	is_cooked = false
	is_burnt = true
	pg_stove.modulate = Color.BLACK
	print("idiot")
	
func takeit() -> String:
	if is_burnt:
		has_beef = false
		is_cooked = false
		is_burnt = false
		pg_stove.visible = false
		pg_stove.value = 0
		pg_stove.modulate = Color.WHITE
		return "burntbeef"
	
	if not is_cooked:
		return ""
	has_beef = false
	is_cooked = false
	pg_stove.visible = false
	return "cookedbeef"
