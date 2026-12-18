extends CanvasLayer

@onready var button: Button = $PlayButton
@onready var cr_button: Button = $CreditButton
@onready var back_button: Button = $"../CreditLayer/BackButton"
@onready var credit_layer: CanvasLayer = $"../CreditLayer"
@onready var main_layer: CanvasLayer = $"."

func _ready() -> void:
	button.pressed.connect(play)
	back_button.pressed.connect(back)
	cr_button.pressed.connect(credit_pressed)
	
func play() -> void:
	get_tree().change_scene_to_file("res://tscn/main.tscn")
	
func credit_pressed() -> void:
	credit_layer.visible = true
	main_layer.visible = false
	
func back() -> void:
	main_layer.visible = true
	credit_layer.visible = false
