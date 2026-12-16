extends CanvasLayer
@onready var score_label: Label = $Score

func  _ready() -> void:
	Events.beep.connect(refresh_label)
	
func refresh_label() -> void:
	score_label.text = "score: " + str(Events.score)
