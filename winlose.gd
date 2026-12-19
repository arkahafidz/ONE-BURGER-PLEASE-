extends CanvasLayer

@onready var button: Button = $BackButton
@onready var title: Label = $Title

func _ready() -> void:
	button.pressed.connect(back)
	if Events.is_win == true:
		title.text = "you won! :D"
	elif Events.is_lose == true:
		title.text = "you lose :("
	
func back() -> void:
	get_tree().change_scene_to_file("res://tscn/mainmenu.tscn")
	Events.reset_var()
