extends Area2D

var available: bool = true
var cd: float = 0.0
var active_customer: Node = null

@onready var customer_scene: PackedScene = preload("res://tscn/customer.tscn")
@onready var spawn_point: Node2D = $SpawnPoint
@onready var point: Node2D = $Point

func _process(delta: float) -> void:
	cd -= delta
	if cd <= 0:
		cd = 3.0
		if available == true:
			spawn_customer()
			
func spawn_customer() -> void:
	var customer = customer_scene.instantiate()
	customer.global_position = spawn_point.global_position
	get_parent().add_child(customer)
	
	active_customer = customer
	available = false
			
	var tween = create_tween()
	tween.tween_property(customer, "global_position", point.global_position, 3.0)
	await tween.finished
	var label = customer.get_node("Label")
	label.text = "one burger please"

func serve_customer() -> void:
	if active_customer == null:
		return
	if is_instance_valid(active_customer):
		active_customer.queue_free()
	active_customer = null
	available = true
