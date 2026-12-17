extends Area2D

var order: Array[String] = []
var burger_ready: bool = false
@onready var plate: Sprite2D = $Plate
@onready var label: Label = $Label
@onready var label_check: Label = $Check
@onready var burger: VBoxContainer = $Burger
var has_plate: bool = false

@onready var beef_texture = preload("res://beef_hand.png")
@onready var downbun_texture = preload("res://downbun_hand.png")
@onready var upbun_texture = preload("res://upbun_hand.png")
@onready var vegs_texture = preload("res://vegs_hand.png")
@onready var cookedbeef_texture = preload("res://cookedbeef_hand.png")
@onready var plate_texture = preload("res://plate_hand.png")
@onready var burger_texture = preload("res://burger_hand.png")
@onready var yes_mark = preload("res://yesmark.png")
@onready var no_mark = preload("res://nomark.png")
@onready var upbun_check: Sprite2D = $Control/UpbunHand
@onready var downbun_check: Sprite2D = $Control/DownbunHand
@onready var cookedbeef_check: Sprite2D = $Control/CookedbeefHand
@onready var vegs_check: Sprite2D = $Control/VegsHand
@onready var one: Sprite2D = $"Control/1"
@onready var two: Sprite2D = $"Control/2"
@onready var three: Sprite2D = $"Control/3"
@onready var four: Sprite2D = $"Control/4"

func _ready() -> void:
	Events.order_stack_triggered.connect(check_orders)

func check_orders(item: String) -> void:
	order.append(item)
	print(order)
	is_burger_ready()
	
func is_burger_ready() -> void:
	if order == ["plate", "downbun", "cookedbeef", "vegs", "upbun"]:
		print("burger cocok")
		burger_ready = true

func pick_ing_last() -> String:
	if order.is_empty():
		return ""
	var last_item: String = order.pop_back()
	match last_item:
		"plate":
			plate.visible = false
			has_plate = false
		"downbun":
			four.texture = no_mark
		"cookedbeef":
			three.texture = no_mark
		"vegs":
			two.texture = no_mark
		"upbun":
			one.texture = no_mark
	if burger.get_child_count() > 0:
		burger.get_child(0).queue_free()
	is_burger_ready()
	print("wooh " + last_item)
	order.erase(last_item)
	return last_item
	
func clear() -> void:
	order.clear()
	has_plate = false
	burger_ready = false
	for child in burger.get_children():
		child.queue_free()
	
func add_item(item:String) -> void: 
	order.append(item)
	print(order)
	match item:
		"plate":
			plate.visible = true
			has_plate = true
			upbun_check.visible = true
			downbun_check.visible = true
			vegs_check.visible = true
			cookedbeef_check.visible = true
			one.visible = true
			two.visible = true
			three.visible = true
			four.visible = true
		"cookedbeef":
			add_texture(cookedbeef_texture)
			three.texture = yes_mark
		"downbun":
			add_texture(downbun_texture)
			four.texture = yes_mark
		"upbun":
			add_texture(upbun_texture)
			one.texture = yes_mark
		"vegs":
			add_texture(vegs_texture)
			two.texture = yes_mark
		
	is_burger_ready()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		label.text = "Press Q or RCTRL to pickup things"
		


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("player"):
		label.text = ""

func add_texture(txtr: Texture2D) -> void:
	var newtr = TextureRect.new()
	newtr.texture = txtr
	
	burger.add_child(newtr)
	burger.move_child(newtr, 0)
	newtr.z_index = 9999
	
	
