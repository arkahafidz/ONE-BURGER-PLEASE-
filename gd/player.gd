extends CharacterBody2D

@onready var interact_label: Label = $"../MainUI/Interact"
@onready var fridge_ui: CanvasLayer = $"../FridgeUI"
@onready var item_on_hand_2d: Sprite2D = $ItemOnHand
@onready var dish: Sprite2D = $"../Table/Dish"
@onready var IB1: Button = $"../FridgeUI/VBoxContainer/IngredientButton1"
@onready var IB2: Button = $"../FridgeUI/VBoxContainer/IngredientButton2"
@onready var IB3: Button = $"../FridgeUI/VBoxContainer/IngredientButton3"
@onready var pg_stove: ProgressBar = $"../Stove/ProgressBar"
@onready var pg_cuttingtable: ProgressBar = $"../CuttingTable/ProgressBar"

var item_on_hand = ""
var walkspeed: int = 300
var player_moving: bool = true
var nearby_station: Node = null
var burger_held: bool = false

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	if player_moving == true:
		var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = input_direction * walkspeed
		move_and_slide()
		
	if nearby_station != null and nearby_station.is_in_group("table") and Input.is_key_pressed(KEY_Q):
		dish_picked()
		
	interact_label.text = item_on_hand

func _on_area_2d_area_entered(area: Area2D) -> void:
	nearby_station = area
	if area.is_in_group("stove"):
		stove_is_triggered()
	elif area.is_in_group("stockrawbeef"):
		srb_is_triggered()
	elif area.is_in_group("stockdownbun"):
		sdb_is_triggered()
	elif area.is_in_group("stockupbun"):
		sub_is_triggered()
	elif area.is_in_group("stockvegs"):
		sv_is_triggered()
	elif area.is_in_group("dishrack"):
		dishrack_is_triggered()
	elif area.is_in_group("table"):
		table_is_triggered()
	elif area.is_in_group("cuttingtable"):
		cuttingtable_is_triggered()
	elif area.is_in_group("trash"):
		trash_is_triggered()
	elif area.is_in_group("cashier"):
		cashier_is_triggered(area)
		
func _on_area_2d_area_exited(area: Area2D) -> void:
	nearby_station = null
	if area.is_in_group("stove"):
		pass
	elif area.is_in_group("fridge"):
		fridge_ui.visible = false

func stove_is_triggered() -> void:
	print("STOOOVEEE")
	interact_label.text = "this is stove"
	if item_on_hand == "beef":
		interact_label.text = "cooking..."
		item_on_hand_2d.visible = false
		player_moving = false
		pg_stove.visible = true
		var tween = create_tween()
		tween.tween_property(pg_stove, "value", 100, 3.0)
		await get_tree().create_timer(3.0).timeout
		pg_stove.value = 0
		pg_stove.visible = false
		player_moving = true
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.BROWN
		interact_label.text = ""
		item_on_hand = "cookedbeef"
	
func srb_is_triggered() -> void:
	beef_picked()
	
func sub_is_triggered() -> void:
	bunup_picked()
	
func sdb_is_triggered() -> void:
	bundown_picked()
	
func sv_is_triggered() -> void:
	veg_picked()
	
func dishrack_is_triggered() -> void:
	if item_on_hand == "":
		print("WAOWOAWOAIWOAIWIA")
		item_on_hand = "dish"
		item_on_hand_2d.modulate = Color.BLACK
		item_on_hand_2d.visible = true

func table_is_triggered() -> void:
	if item_on_hand == "dish":
		dish.visible = true
		item_on_hand = ""
		item_on_hand_2d.modulate = Color.WHITE
		item_on_hand_2d.visible = false
		Events.order_stack_triggered.emit("dish")
		
	if item_on_hand == "cookedbeef":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		Events.order_stack_triggered.emit("cookedbeef")
		
	if item_on_hand == "vegs":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		Events.order_stack_triggered.emit("vegs")
		
	if item_on_hand == "downbun":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		Events.order_stack_triggered.emit("downbun")
		
	if item_on_hand == "upbun":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		Events.order_stack_triggered.emit("upbun")
		
func cuttingtable_is_triggered() -> void:
	if item_on_hand == "bun":
		item_on_hand = ""
		item_on_hand_2d.visible = false
		player_moving = false
		pg_cuttingtable.visible = true
		var tween = create_tween()
		tween.tween_property(pg_cuttingtable, "value", 100, 2.0)
		await get_tree().create_timer(2.0).timeout
		pg_cuttingtable.visible = false
		pg_cuttingtable.value = 0
		player_moving = true
		item_on_hand = "cut_buns"
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.PURPLE

	if item_on_hand == "vegs":
		item_on_hand = ""
		item_on_hand_2d.visible = false
		player_moving = false
		await get_tree().create_timer(2.0).timeout
		player_moving = true
		item_on_hand = "cut_vegs"
		item_on_hand_2d.modulate = Color.DARK_GREEN
		item_on_hand_2d.visible = true
		
func trash_is_triggered() -> void:
	item_on_hand = ""
	item_on_hand_2d.visible = false
		
func beef_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand = "beef"
		
func bunup_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.WHEAT
		item_on_hand = "upbun"
		
func bundown_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.WHEAT
		item_on_hand = "downbun"
		
func veg_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.GREEN
		item_on_hand = "vegs"
		
func dish_picked() -> void:
	if nearby_station != null and nearby_station.get("burger_ready") == true:
		burger_held = true
		item_on_hand = "burger"
		item_on_hand_2d.visible
		
func cashier_is_triggered(cashier: Area2D) -> void:
	if burger_held == true or item_on_hand == "burger":
		if cashier.has_method("serve_customer"):
			cashier.serve_customer()
		burger_held = false
		item_on_hand = ""
		item_on_hand_2d.visible = false
