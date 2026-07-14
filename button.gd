extends Button

@onready var audio = $AudioStreamPlayer2D

func tocar():
	
	audio.stop()
	audio.play()

func _pressed():
	tocar()

func _process(delta):
	if Input.is_action_just_pressed("J"):
		tocar()
