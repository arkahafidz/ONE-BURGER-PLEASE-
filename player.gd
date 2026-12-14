extends CharacterBody2D

@onready var interact_label: Label = $"../MainUI/Interact"
@onready var fridge_ui: CanvasLayer = $"../FridgeUI"
@onready var item_on_hand_2d: Sprite2D = $ItemOnHand
@onready var dish: Sprite2D = $"../Table/Dish"
@onready var IB1: Button = $"../FridgeUI/VBoxContainer/IngredientButton1"
@onready var IB2: Button = $"../FridgeUI/VBoxContainer/IngredientButton2"
@onready var IB3: Button = $"../FridgeUI/VBoxContainer/IngredientButton3"

var item_on_hand = ""
var walkspeed: int = 300
var stacks: Array[String] = []
var player_moving: bool = true

func _ready() -> void:
	IB1.pressed.connect(beef_picked)
	IB2.pressed.connect(bun_picked)
	IB3.pressed.connect(veg_picked)

func _physics_process(_delta: float) -> void:
	if player_moving == true:
		var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = input_direction * walkspeed
		move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("stove"):
		stove_is_triggered()
	elif area.is_in_group("fridge"):
		fridge_is_triggered()
	elif area.is_in_group("dishrack"):
		dishrack_is_triggered()
	elif area.is_in_group("table"):
		table_is_triggered()
	elif area.is_in_group("cuttingtable"):
		cuttingtable_is_triggered()
	
func _on_area_2d_area_exited(area: Area2D) -> void:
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
		await get_tree().create_timer(3.0).timeout
		player_moving = true
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.BROWN
		interact_label.text = ""
		item_on_hand = "cookedbeef"
	
func fridge_is_triggered() -> void:
	print("FRIIIDDGEEE")
	fridge_ui.visible = true
	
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
		stacks.append("dish")
		print(stacks)
		
	if item_on_hand == "cookedbeef":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		stacks.append("cookedbeef")
		print(stacks)
		
	if item_on_hand == "cut_vegs":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		stacks.append("cut_vegs")
		print(stacks)
		
	if item_on_hand == "cut_buns":
		print("placed")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		stacks.append("cut_buns")
		print(stacks)
		
func cuttingtable_is_triggered() -> void:
	if item_on_hand == "bun":
		print("cutting")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		player_moving = false
		await get_tree().create_timer(2.0).timeout
		player_moving = true
		print("done cutting")
		item_on_hand = "cut_buns"
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.PURPLE

	if item_on_hand == "vegs":
		print("cutting")
		item_on_hand = ""
		item_on_hand_2d.visible = false
		player_moving = false
		await get_tree().create_timer(2.0).timeout
		player_moving = true
		print("done cutting")
		item_on_hand = "cut_vegs"
		item_on_hand_2d.modulate = Color.DARK_GREEN
		item_on_hand_2d.visible = true
		
func beef_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand = "beef"
		
func bun_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.WHEAT
		item_on_hand = "bun"
		
func veg_picked() -> void:
	if item_on_hand == "":
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.GREEN
		item_on_hand = "vegs"
