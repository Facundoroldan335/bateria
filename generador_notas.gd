extends Node2D

# Arrastra tu escena 'nota.tscn' desde el explorador de archivos a esta propiedad en el inspector
@export var nota_escena: PackedScene

# Aquí definiremos las posiciones X de tus 4 carriles en pantalla
# Ajusta estos números de acuerdo a la posición X real de tus carriles 1, 2, 3 y 4
@export var posiciones_x: Array[float] = [150.0, 300.0, 450.0, 600.0]

@onready var timer_spawn: Timer = $TimerSpawn

func _ready() -> void:
	timer_spawn.timeout.connect(_on_timer_spawn_timeout)

func _on_timer_spawn_timeout() -> void:
	if not nota_escena:
		return
	
	# Elegimos un carril aleatorio
	var x_elegida = posiciones_x.pick_random()
	
	# Creamos la nota
	var nueva_nota = nota_escena.instantiate()
	
	# La posicionamos justo por encima de la pantalla en la columna elegida
	nueva_nota.position = Vector2(x_elegida, -50)
	
	# La añadimos a la escena
	get_parent().add_child(nueva_nota)
