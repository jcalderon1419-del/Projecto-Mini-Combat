extends Node

class_name WeaponManager

# =============================================
# WEAPON MANAGER - Gestiona todas las armas
# Cambiar, equipar, disparar
# =============================================

signal arma_cambiada(indice: int, arma: WeaponBase)

var armas: Array[WeaponBase] = []
var indice_actual: int = 0
var arma_actual: WeaponBase = null

# Rutas de escenas de armas
const ESCENA_PISTOL: String = "res://escenas/armas/Pistol.tscn"
const ESCENA_RIFLE: String = "res://escenas/armas/Rifle.tscn"
const ESCENA_SHOTGUN: String = "res://escenas/armas/Shotgun.tscn"


func _ready() -> void:
	_cargar_armas()


func _process(delta: float) -> void:
	_procesar_input()


func _cargar_armas() -> void:
	var pistola = Pistol.new()
	var rifle = Rifle.new()
	var escopeta = Shotgun.new()

	agregar_arma(pistola)
	agregar_arma(rifle)
	agregar_arma(escopeta)

	# Espera un frame y equipa
	await get_tree().process_frame
	equipar_arma(0)


func agregar_arma(arma: WeaponBase) -> void:
	armas.append(arma)
	add_child(arma)
	arma.visible = false


func equipar_arma(indice: int) -> void:
	if indice < 0 or indice >= armas.size():
		return

	# Desequipa la actual
	if arma_actual:
		arma_actual.desequipar()

	# Equipa la nueva
	indice_actual = indice
	arma_actual = armas[indice]
	arma_actual.equipar()

	emit_signal("arma_cambiada", indice_actual, arma_actual)
	print("Arma equipada: ", arma_actual.nombre_arma)


func arma_siguiente() -> void:
	var siguiente = (indice_actual + 1) % armas.size()
	equipar_arma(siguiente)


func arma_anterior() -> void:
	var anterior = (indice_actual - 1 + armas.size()) % armas.size()
	equipar_arma(anterior)


func _procesar_input() -> void:
	if arma_actual == null:
		return

	# Disparar
	if InputManager.instancia.disparando():
		arma_actual.intentar_disparar()

	# Recargar
	if InputManager.instancia.recargando():
		arma_actual.recargar()

	# Cambiar arma con rueda del mouse
	if Input.is_action_just_pressed("ui_page_up"):
		arma_siguiente()
	if Input.is_action_just_pressed("ui_page_down"):
		arma_anterior()

	# Cambiar arma con números
	if Input.is_action_just_pressed("ui_home"):
		equipar_arma(0)
