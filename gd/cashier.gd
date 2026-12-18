extends Area2D

var available: bool = true
var cd: float = 0.0
var active_customer: Node = null

var wait_dur: float = 30.0
var wait_timer: float = 0.0
var is_waiting: bool = false

@onready var customer_scene: PackedScene = preload("res://tscn/customer.tscn")
@onready var spawn_point: Node2D = $SpawnPoint
@onready var point: Node2D = $Point
@onready var fail_serve_sfx = preload("res://sfx/universfield-fail-reaction-123103.mp3")
@onready var thanks_sfx = preload("res://sfx/freesound_community-thank-you-99932.mp3")

func _process(delta: float) -> void:
	cd -= delta
	if cd <= 0:
		cd = 3.0
		if available == true:
			spawn_customer()
			
	if is_waiting == true and is_instance_valid(active_customer):
		var label_cust = active_customer.get_node_or_null("Panel/Label")
		var pg_cust = active_customer.get_node_or_null("ProgressBar")
		wait_timer -= delta
		pg_cust.value = wait_timer
		if wait_timer <= 0.0:
			is_waiting = false
			label_cust.text = ">:("
			await get_tree().create_timer(1.0).timeout
			customer_left()
		
func play_sfx(sfx: AudioStream) -> void:
	if sfx == null:
		return
	var sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = sfx
	add_child(sfx_player)
	sfx_player.play()
	
	sfx_player.finished.connect(sfx_player.queue_free)
			
func spawn_customer() -> void:
	var customer = customer_scene.instantiate()
	customer.global_position = spawn_point.global_position
	get_parent().add_child(customer)
	
	active_customer = customer
	available = false
	is_waiting = false
			
	var tween = create_tween()
	tween.tween_property(customer, "global_position", point.global_position, 1.0)
	await tween.finished
	if not is_instance_valid(customer) or active_customer != customer:
		return
	var label = customer.get_node("Panel/Label")
	var panel = customer.get_node("Panel")
	label.text = "one burger please"
	panel.visible = true
	wait_timer = wait_dur
	is_waiting = true

func serve_customer() -> void:
	is_waiting = false
	wait_timer = 0.0
	if active_customer == null:
		return
	if is_instance_valid(active_customer):
		var label_cust = active_customer.get_node_or_null("Panel/Label")
		label_cust.text = ":D <3"
		play_sfx(thanks_sfx)
		await get_tree().create_timer(1.0).timeout
		active_customer.queue_free()
		Events.stars += 1
		Events.stars_signal.emit()
		Events.check_win_lose()
	active_customer = null
	available = true
	cd = 3.0
	
func customer_left() -> void:
	is_waiting = false
	wait_timer = 0.0
	if is_instance_valid(active_customer):
		play_sfx(fail_serve_sfx)
		active_customer.queue_free()
		Events.stars -= 1
		Events.stars_signal.emit()
		Events.check_win_lose()
	active_customer = null
	available = true
	cd = 3.0
