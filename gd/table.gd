extends Area2D

var order: Array[String] = []
var burger_ready: bool = false
@onready var plate: Sprite2D = $Plate
@onready var label: Label = $Label
@onready var label_check: Label = $Check
@onready var burger: VBoxContainer = $Burger
var has_plate: bool = false

@onready var beef_texture = preload("res://assets/beef_hand.png")
@onready var downbun_texture = preload("res://assets/downbun_hand.png")
@onready var upbun_texture = preload("res://assets/upbun_hand.png")
@onready var vegs_texture = preload("res://assets/vegs_hand.png")
@onready var cookedbeef_texture = preload("res://assets/cookedbeef_hand.png")
@onready var plate_texture = preload("res://assets/plate_hand.png")
@onready var burger_texture = preload("res://assets/burger_hand.png")
@onready var tomato_texture = preload("res://assets/tomato_hand.png")
@onready var cheese_texture = preload("res://assets/cheese_hand.png")
@onready var yes_mark = preload("res://assets/yesmark.png")
@onready var no_mark = preload("res://assets/nomark.png")
@onready var upbun_check: Sprite2D = $Control/UpbunHand
@onready var downbun_check: Sprite2D = $Control/DownbunHand
@onready var cookedbeef_check: Sprite2D = $Control/CookedbeefHand
@onready var vegs_check: Sprite2D = $Control/VegsHand
@onready var tomato_check: Sprite2D = $Control/TomatoHand
@onready var cheese_check: Sprite2D = $Control/CheeseHand
@onready var one: Sprite2D = $"Control/1"
@onready var two: Sprite2D = $"Control/2"
@onready var three: Sprite2D = $"Control/3"
@onready var four: Sprite2D = $"Control/4"
@onready var five: Sprite2D = $"Control/5"
@onready var six: Sprite2D = $"Control/6"
@onready var up_rect: TextureRect = $Up
@onready var tmt_rect: TextureRect = $Tomato
@onready var chs_rect: TextureRect = $Cheese
@onready var cb_rect: TextureRect = $CB
@onready var vegs_rect: TextureRect = $Vegs
@onready var down_rect: TextureRect = $Down

func _ready() -> void:
	one.texture = no_mark
	two.texture = no_mark
	three.texture = no_mark
	four.texture = no_mark
	five.texture = no_mark
	six.texture = no_mark

func check_orders(item: String) -> void:
	order.append(item)
	print(order)
	is_burger_ready()

func is_burger_ready() -> void:
	if order == ["plate", "downbun", "vegs", "cookedbeef", "cheese", "tomato", "upbun"]:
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
			burger_ready = false
			one.texture = no_mark
			two.texture = no_mark
			three.texture = no_mark
			four.texture = no_mark
			five.texture = no_mark
			six.texture = no_mark
			one.visible = false
			two.visible = false
			three.visible = false
			four.visible = false
			five.visible = false
			six.visible = false
			upbun_check.visible = false
			downbun_check.visible = false
			vegs_check.visible = false
			cookedbeef_check.visible = false
			tomato_check.visible = false
			cheese_check.visible = false
		"downbun":
			six.texture = no_mark
			burger_ready = false
		"cookedbeef":
			four.texture = no_mark
			burger_ready = false
		"vegs":
			five.texture = no_mark
			burger_ready = false
		"upbun":
			one.texture = no_mark
			burger_ready = false
		"cheese":
			three.texture = no_mark
			burger_ready = false
		"tomato":
			two.texture = no_mark
			burger_ready = false
	var part = get_rects(last_item)
	if part != null:
		if part.get_parent() != self:
			part.reparent(self)
		part.visible = false
	is_burger_ready()
	print("debug" + last_item)
	print("debug" + str(order))
	return last_item
	
func get_rects(item: String) -> TextureRect:
	match item:
		"upbun":
			return up_rect
		"tomato":
			return tmt_rect
		"cheese":
			return chs_rect
		"cookedbeef":
			return cb_rect
		"vegs":
			return vegs_rect
		"downbun":
			return down_rect
		_:
			return null
	
func clear() -> void:
	plate.visible = false
	order.clear()
	has_plate = false
	burger_ready = false
	one.texture = no_mark
	two.texture = no_mark
	three.texture = no_mark
	four.texture = no_mark
	five.texture = no_mark
	six.texture = no_mark
	one.visible = false
	two.visible = false
	three.visible = false
	four.visible = false
	five.visible = false
	six.visible = false
	upbun_check.visible = false
	downbun_check.visible = false
	vegs_check.visible = false
	cookedbeef_check.visible = false
	tomato_check.visible = false
	cheese_check.visible = false
	reset_from_vbox()
	
func add_item(item:String) -> bool: 
	var added = false
	match item:
		"plate":
			if has_plate == false:
				plate.visible = true
				has_plate = true
				upbun_check.visible = true
				downbun_check.visible = true
				vegs_check.visible = true
				cookedbeef_check.visible = true
				tomato_check.visible = true
				cheese_check.visible = true
				one.visible = true
				two.visible = true
				three.visible = true
				four.visible = true
				five.visible = true
				six.visible = true
				order.append(item)
				added = true
		"cookedbeef":
			if four.texture == no_mark:
				move_to_vbox(cb_rect)
				four.texture = yes_mark
				order.append(item)
				added = true
		"downbun":
			if six.texture == no_mark:
				move_to_vbox(down_rect)
				six.texture = yes_mark
				order.append(item)
				added = true
		"upbun":
			if one.texture == no_mark:
				move_to_vbox(up_rect)
				one.texture = yes_mark
				order.append(item)
				added = true
		"vegs":
			if five.texture == no_mark:
				move_to_vbox(vegs_rect)
				five.texture = yes_mark
				order.append(item)
				added = true
		"tomato":
			if two.texture == no_mark:
				move_to_vbox(tmt_rect)
				two.texture = yes_mark
				order.append(item)
				added = true
		"cheese":
			if three.texture == no_mark:
				move_to_vbox(chs_rect)
				three.texture = yes_mark
				order.append(item)
				added = true
				
	if added == true:
		print(order)
		is_burger_ready()
	return added

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		label.text = "press Q or / to pickup things"

func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("player"):
		label.text = ""

func add_texture(txtr: Texture2D) -> void:
	var newtr = TextureRect.new()
	newtr.texture = txtr
	
	burger.add_child(newtr)
	burger.move_child(newtr, 0)
	newtr.z_index = 9999
	
func move_to_vbox(part: TextureRect) -> void:
	if part == null:
		return
	if part.get_parent() != burger:
		part.reparent(burger)
	burger.move_child(part, 0)
	part.visible = true
	
func reset_from_vbox() -> void:
	for part in [up_rect, tmt_rect, chs_rect, cb_rect, vegs_rect, down_rect]:
		if part == null:
			continue
		if part.get_parent() != self:
			part.reparent(self)
		part.visible = false
