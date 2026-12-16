extends Area2D

var order: Array[String] = []
var burger_ready: bool = false
@onready var plate: Sprite2D = $Plate
@onready var label: Label = $Label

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
	if last_item == "plate":
		plate.visible = false
	is_burger_ready()
	print("wooh " + last_item)
	order.erase(last_item)
	return last_item
	
func clear() -> void:
	order.clear()
	burger_ready = false
	
func add_item(item:String) -> void: 
	order.append(item)
	print(order)
	if item == "plate":
		plate.visible = true
		plate.modulate = Color.BLACK
	is_burger_ready()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		label.text = "Press Q or RCTRL to pickup things"
		


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("player"):
		label.text = ""
