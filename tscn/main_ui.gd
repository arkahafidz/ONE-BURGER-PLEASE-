extends CanvasLayer
@onready var score_label: Label = $Score
@onready var s1: TextureRect = $Stars/Star1
@onready var s2: TextureRect = $Stars/Star2
@onready var s3: TextureRect = $Stars/Star3
@onready var s4: TextureRect = $Stars/Star4
@onready var s5: TextureRect = $Stars/Star5
@onready var light_texture = preload("res://assets/star_glow.png")
@onready var dark_texture = preload("res://assets/star_empty.png")

func  _ready() -> void:
	Events.beep.connect(refresh_label)
	Events.stars_signal.connect(trigger_stars_ui)
	
func refresh_label() -> void:
	score_label.text = "Score: " + str(Events.score) + "/10"

func trigger_stars_ui() -> void:
	match Events.stars:
		1:
			s1.texture = light_texture
			s2.texture = dark_texture
			s3.texture = dark_texture
			s4.texture = dark_texture
			s5.texture = dark_texture
		2:
			s1.texture = light_texture
			s2.texture = light_texture
			s3.texture = dark_texture
			s4.texture = dark_texture
			s5.texture = dark_texture
		3:
			s1.texture = light_texture
			s2.texture = light_texture
			s3.texture = light_texture
			s4.texture = dark_texture
			s5.texture = dark_texture
		4:
			s1.texture = light_texture
			s2.texture = light_texture
			s3.texture = light_texture
			s4.texture = light_texture
			s5.texture = dark_texture
		5:
			s1.texture = light_texture
			s2.texture = light_texture
			s3.texture = light_texture
			s4.texture = light_texture
			s5.texture = light_texture
