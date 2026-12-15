extends Area2D

var order: Array[String] = []
var burger_ready: bool = false

func _ready() -> void:
	Events.order_stack_triggered.connect(check_orders)

func check_orders(item: String) -> void:
	order.append(item)
	print(order)
	is_burger_ready()
	
func is_burger_ready() -> void:
	if order == ["dish", "downbun", "cookedbeef", "vegs", "upbun"]:
		print("burger cocok")
		burger_ready = true
