extends Button

@onready var audio = $AudioStreamPlayer

func _pressed():
	audio.stop()
	audio.play()
