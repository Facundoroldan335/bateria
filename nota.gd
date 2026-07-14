extends Area2D

@export var velocidad: float = 350.0  # Velocidad a la que cae

func _ready() -> void:
	add_to_group("notas")  # Esto nos sirve para identificar que es una nota al chocar

func _process(delta: float) -> void:
	position.y += velocidad * delta  # Cae hacia abajo

	# Si sale de la pantalla por abajo, se elimina sola para no consumir memoria
	if position.y > 700: 
		queue_free()
