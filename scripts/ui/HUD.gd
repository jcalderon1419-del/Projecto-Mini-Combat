extends CanvasLayer

class_name HUD

@onready var barra_vida: ProgressBar = $Contenedor/BarraVida
@onready var texto_vida: Label = $Contenedor/TextoVida
@onready var municion: Label = $Contenedor/Municion
@onready var mira: Control = $Contenedor/Mira
@onready var kills: Label = $Contenedor/Kills
@onready var nombre_arma: Label = $Contenedor/NombreArma

var jugador: Player = null
var arma_manager: WeaponManager = null


func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	_conectar_jugador()


func _process(_delta: float) -> void:
	if arma_manager and arma_manager.arma_actual:
		var arma = arma_manager.arma_actual
		municion.text = str(arma.municion_actual) + " / " + str(arma.municion_reserva)
		nombre_arma.text = arma.nombre_arma


func _conectar_jugador() -> void:
	jugador = get_tree().get_first_node_in_group("jugador")
	if jugador == null:
		push_error("HUD: No se encontró el jugador")
		return

	var salud = jugador.get_node("Componentes/Salud")
	salud.vida_cambiada.connect(_actualizar_vida)

	arma_manager = jugador.get_node("Armas")
	arma_manager.arma_cambiada.connect(_actualizar_arma)

	var stats = jugador.get_node("Componentes/Stats")
	stats.stats_actualizadas.connect(_actualizar_kills)

	_actualizar_vida(100, 100)
	_actualizar_kills()
	print("HUD conectado al jugador")


func _actualizar_vida(actual: int, maxima: int) -> void:
	barra_vida.max_value = maxima
	barra_vida.value = actual
	texto_vida.text = str(actual) + " / " + str(maxima)
	if actual > 60:
		barra_vida.modulate = Color(0.2, 0.9, 0.2)
	elif actual > 30:
		barra_vida.modulate = Color(0.9, 0.9, 0.2)
	else:
		barra_vida.modulate = Color(0.9, 0.2, 0.2)


func _actualizar_municion(actual: int, reserva: int) -> void:
	municion.text = str(actual) + " / " + str(reserva)


func _actualizar_arma(indice: int, arma: WeaponBase) -> void:
	nombre_arma.text = arma.nombre_arma
	if not arma.municion_cambiada.is_connected(_actualizar_municion):
		arma.municion_cambiada.connect(_actualizar_municion)
	_actualizar_municion(arma.municion_actual, arma.municion_reserva)


func _actualizar_kills() -> void:
	var stats = jugador.get_node("Componentes/Stats")
	kills.text = "Kills: " + str(stats.kills)
