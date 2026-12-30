extends CanvasLayer
# Vida, nivel y pociones en la esquina, y avisos cortos ("Partida guardada").

@onready var barra: ProgressBar = $Panel/Datos/Vida
@onready var texto: Label = $Panel/Datos/Texto
@onready var label_aviso: Label = $Aviso

var animacion_aviso: Tween


func _ready():
	label_aviso.hide()


func _process(_delta):
	barra.max_value = PlayerStats.maxHealth
	barra.value = PlayerStats.health
	var pociones = 0
	for nombre in PlayerStats.objetos:
		pociones += PlayerStats.objetos[nombre]
	texto.text = "Nv %d   %d/%d   Pociones %d" % [PlayerStats.level, PlayerStats.health, PlayerStats.maxHealth, pociones]


func aviso(mensaje: String, segundos: float = 1.2):
	label_aviso.text = mensaje
	label_aviso.modulate.a = 1.0
	label_aviso.show()
	if animacion_aviso:
		animacion_aviso.kill()  # un aviso nuevo sustituye al anterior
	animacion_aviso = create_tween()
	animacion_aviso.tween_interval(segundos)
	animacion_aviso.tween_property(label_aviso, "modulate:a", 0.0, 0.5)
