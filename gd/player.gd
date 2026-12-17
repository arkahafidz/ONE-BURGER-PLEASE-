extends CharacterBody2D

@onready var interact_label: Label = $"../MainUI/Interact"
@onready var fridge_ui: CanvasLayer = $"../FridgeUI"
@onready var item_on_hand_2d: Sprite2D = $ItemOnHand
@onready var IB1: Button = $"../FridgeUI/VBoxContainer/IngredientButton1"
@onready var IB2: Button = $"../FridgeUI/VBoxContainer/IngredientButton2"
@onready var IB3: Button = $"../FridgeUI/VBoxContainer/IngredientButton3"
@onready var pg_stove: ProgressBar = $"../Stove/ProgressBar"
@onready var pg_cuttingtable: ProgressBar = $"../CuttingTable/ProgressBar"

@onready var beef_texture = preload("res://beef_hand.png")
@onready var downbun_texture = preload("res://downbun_hand.png")
@onready var upbun_texture = preload("res://upbun_hand.png")
@onready var vegs_texture = preload("res://vegs_hand.png")
@onready var cookedbeef_texture = preload("res://cookedbeef_hand.png")
@onready var plate_texture = preload("res://plate_hand.png")
@onready var burger_texture = preload("res://burger_hand.png")

@onready var asp1: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var asp2: AudioStreamPlayer = $"../AudioStreamPlayer2"
@onready var plate_sfx = preload("res://freesound_community-plate-rack_5-79456.mp3")
@onready var cooking_sfx = preload("res://justsomesounds-cooking-sound-442650.mp3")
@onready var put_sfx = preload("res://freesound_community-put_item-83043.mp3")
@onready var place_sfx = preload("res://freesound_community-place-100513.mp3")
@onready var purge_sfx = preload("res://i_talha-booth_bindrop-637674.mp3")
@onready var bell_sfx = preload("res://soundreality-bell-sound-effect-613873.mp3")
@onready var correct_sfx = preload("res://freesound_community-correct-6033.mp3")

var item_on_hand = ""
var walkspeed: int = 300
var player_moving: bool = true
var nearby_station: Node = null
var burger_held: bool = false

@export var player_id: int = 1
var k_left: String = ""
var k_right: String = ""
var k_up: String = ""
var k_down: String = ""
var k_action: String = ""

func _ready() -> void:
	if player_id == 1:
		k_left = "left1"
		k_right = "right1"
		k_up = "up1"
		k_down = "down1"
		k_action = "act1"
	else:
		k_left = "left2"
		k_right = "right2"
		k_up = "up2"
		k_down = "down2"
		k_action = "act2"

func _physics_process(_delta: float) -> void:
	if player_moving == true:
		var input_direction = Input.get_vector(k_left, k_right, k_up, k_down)
		velocity = input_direction * walkspeed
		move_and_slide()
		
	if nearby_station != null and nearby_station.is_in_group("table") and Input.is_action_just_pressed(k_action):
		dish_picked()
		
	interact_label.text = item_on_hand

func play_sfx(sfx: AudioStream) -> void:
	if sfx == null:
		return
	var sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = sfx
	add_child(sfx_player)
	sfx_player.play()
	
	sfx_player.finished.connect(sfx_player.queue_free)
	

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
	elif area.is_in_group("platerack"):
		platerack_is_triggered()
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

func stove_is_triggereddd() -> void:
	print("STOOOVEEE")
	interact_label.text = "this is stove"
	if item_on_hand == "beef":
		
		interact_label.text = "cooking..."
		item_on_hand_2d.visible = false
		pg_stove.visible = true
		var tween = create_tween()
		tween.tween_property(pg_stove, "value", 100, 3.0)
		await get_tree().create_timer(5.0).timeout

		pg_stove.value = 0
		pg_stove.visible = false
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.BROWN
		interact_label.text = ""
		item_on_hand = "cookedbeef"
		
func stove_is_triggered() -> void:
	if nearby_station == null:
		return
	
	if item_on_hand == "beef" and nearby_station.has_method("start_cook"):
		if nearby_station.get("has_beef") == false and nearby_station.get("is_cooked") == false and nearby_station.get("is_burnt") == false:
			item_on_hand = ""
			item_on_hand_2d.visible = false
			nearby_station.start_cook()
		return
	
	if item_on_hand == "" and nearby_station.has_method("takeit"):
		var cooked: String = nearby_station.takeit()
		if cooked == "burntbeef":
			item_on_hand = "burntbeef"
			item_on_hand_2d.visible = true
			item_on_hand_2d.texture = beef_texture
			item_on_hand_2d.modulate = Color.BROWN
		if cooked == "cookedbeef":
			item_on_hand = "cookedbeef"
			item_on_hand_2d.texture = cookedbeef_texture
			item_on_hand_2d.visible = true

	
func srb_is_triggered() -> void:
	beef_picked()
	
func sub_is_triggered() -> void:
	bunup_picked()
	
func sdb_is_triggered() -> void:
	bundown_picked()
	
func sv_is_triggered() -> void:
	veg_picked()
	
func platerack_is_triggered() -> void:
	if item_on_hand == "":
		play_sfx(plate_sfx)
		print("WAOWOAWOAIWOAIWIA")
		item_on_hand = "plate"
		item_on_hand_2d.modulate = Color.WHITE
		item_on_hand_2d.texture = plate_texture
		item_on_hand_2d.visible = true

func table_is_triggereddd() -> void:
	if item_on_hand == "plate":
		item_on_hand = ""
		item_on_hand_2d.modulate = Color.WHITE
		item_on_hand_2d.visible = false
		Events.order_stack_triggered.emit("plate")
		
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
		
func table_is_triggered() -> void:
	if nearby_station == null or not nearby_station.has_method("add_item"):
		return
	if item_on_hand == "plate":
		play_sfx(place_sfx)
		nearby_station.add_item(item_on_hand)
		item_on_hand = ""
		item_on_hand_2d.visible = false
	if item_on_hand in ["cookedbeef", "vegs", "downbun", "upbun"] and nearby_station.get("has_plate") == true:
		play_sfx(place_sfx)
		nearby_station.add_item(item_on_hand)
		item_on_hand = ""
		item_on_hand_2d.visible = false
		
func cuttingtable_is_triggered() -> void:
	return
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
	if item_on_hand != "":
		play_sfx(purge_sfx)
		item_on_hand = ""
		item_on_hand_2d.visible = false
		
func beef_picked() -> void:
	if item_on_hand == "":
		play_sfx(put_sfx)
		item_on_hand_2d.visible = true
		item_on_hand_2d.texture = beef_texture
		item_on_hand = "beef"
		
func bunup_picked() -> void:
	if item_on_hand == "":
		play_sfx(put_sfx)
		item_on_hand_2d.visible = true
		item_on_hand_2d.texture = upbun_texture
		item_on_hand = "upbun"
		
func bundown_picked() -> void:
	if item_on_hand == "":
		play_sfx(put_sfx)
		item_on_hand_2d.visible = true
		item_on_hand_2d.texture = downbun_texture
		item_on_hand = "downbun"
		
func veg_picked() -> void:
	if item_on_hand == "":
		play_sfx(put_sfx)
		item_on_hand_2d.visible = true
		item_on_hand_2d.texture = vegs_texture
		item_on_hand = "vegs"
		
func dish_pickeddd() -> void:
	if nearby_station != null and nearby_station.get("burger_ready") == true:
		burger_held = true
		item_on_hand = "burger"
		item_on_hand_2d.visible
		
func dish_picked() -> void:
	if item_on_hand != "":
		return
	
	if nearby_station.get("burger_ready") == true:
		play_sfx(put_sfx)
		burger_held = true
		item_on_hand = "burger"
		item_on_hand_2d.visible = true
		item_on_hand_2d.modulate = Color.WHITE
		item_on_hand_2d.texture = burger_texture
		if nearby_station.has_method("clear"):
			nearby_station.clear()
		print("burgerrr")
		return
	
	if nearby_station == null or not nearby_station.has_method("pick_ing_last"):
		return
		
	var taken: String = nearby_station.pick_ing_last()
		
	if taken == "":
		return
		
	item_on_hand = taken
	item_on_hand_2d.visible = true
	
	match taken:
		"plate": 
			item_on_hand_2d.texture = plate_texture
		"cookedbeef":
			item_on_hand_2d.texture = cookedbeef_texture
		"vegs":
			item_on_hand_2d.texture = vegs_texture
		"downbun":
			item_on_hand_2d.texture = downbun_texture
		"upbun":
			item_on_hand_2d.texture = upbun_texture
		"burger":
			item_on_hand_2d.texture = burger_texture
		
func cashier_is_triggered(cashier: Area2D) -> void:
	if burger_held == true or item_on_hand == "burger":
		if cashier.has_method("serve_customer"):
			play_sfx(bell_sfx)
			cashier.serve_customer()
			Events.score += 1
			Events.beep.emit()
		burger_held = false
		item_on_hand = ""
		item_on_hand_2d.visible = false
