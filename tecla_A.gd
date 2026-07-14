extends Button

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var zona_deteccion: Area2D = $ZonaDeteccion  # El Area2D que añadiste al botón

# Lista para almacenar las notas que están colisionando en este momento
var notas_en_zona: Array[Area2D] = []

func _ready() -> void:
	# Conectamos las señales del Area2D para saber cuándo entra y sale una nota
	if zona_deteccion:
		zona_deteccion.area_entered.connect(_on_nota_entró)
		zona_deteccion.area_exited.connect(_on_nota_salió)

func tocar() -> void:
	audio.stop()
	audio.play()
	
	# Verificar si había una nota en la zona al presionar
	if notas_en_zona.size() > 0:
		var nota_presionada = notas_en_zona.pop_front() # Tomamos la nota más antigua en la zona
		nota_presionada.queue_free() # La destruimos porque fue recolectada con éxito
		
		print("¡CORRECTO! Le diste a la nota en el momento justo")
		# TODO: Aquí puedes sumar puntos o disparar un efecto visual de éxito
	else:
		print("¡INCORRECTO! Presionaste al aire")
		# TODO: Aquí puedes restar vida o poner un efecto de fallo

# Este método se ejecuta automáticamente si das clic físico al botón en pantalla
func _pressed() -> void:
	tocar()

# Este método se ejecuta cuando presionas la tecla en el teclado
func _process(_delta: float) -> void:
	# Recuerda configurar estas acciones ("J", etc.) en los Ajustes del Proyecto -> Mapa de Entradas
	# Cada botón deberá escuchar su tecla correspondiente
	if name == "ButtonBean" and Input.is_action_just_pressed("A"):
		tocar()
	# Añade condicionales similares si usas el mismo script para todos con diferentes teclas

func _on_nota_entró(area: Area2D) -> void:
	if area.is_in_group("notas"):
		notas_en_zona.append(area)

func _on_nota_salió(area: Area2D) -> void:
	if area in notas_en_zona:
		notas_en_zona.erase(area)
		print("¡INCORRECTO! Se te escapó la nota")
