extends Node

class_name InputManager

# =============================================
# INPUT MANAGER - Maneja todos los controles
# Centraliza inputs para fácil configuración
# =============================================

signal accion_presionada(accion: String)
signal accion_soltada(accion: String)

# Acciones del juego (deben coincidir con Project > Input Map)
const MOVER_ADELANTE: String = "mover_adelante"
const MOVER_ATRAS: String = "mover_atras"
const MOVER_IZQUIERDA: String = "mover_izquierda"
const MOVER_DERECHA: String = "mover_derecha"
const SALTAR: String = "saltar"
const CORRER: String = "correr"
const DISPARAR: String = "disparar"
const APUNTAR: String = "apuntar"
const RECARGAR: String = "recargar"
const INVENTARIO: String = "inventario"
const PAUSA: String = "pausa"
const AGACHARSE: String = "agacharse"

static var instancia: InputManager


func _ready() -> void:
	if instancia == null:
		instancia = self
	else:
		queue_free()
		return


func _input(event: InputEvent) -> void:
	# Detecta cualquier acción y emite señal
	for accion in _obtener_todas_acciones():
		if event.is_action_pressed(accion):
			emit_signal("accion_presionada", accion)
		elif event.is_action_released(accion):
			emit_signal("accion_soltada", accion)


# ---- MÉTODOS DE CONSULTA ----

func moviendo_adelante() -> bool:
	return Input.is_action_pressed(MOVER_ADELANTE)

func moviendo_atras() -> bool:
	return Input.is_action_pressed(MOVER_ATRAS)

func moviendo_izquierda() -> bool:
	return Input.is_action_pressed(MOVER_IZQUIERDA)

func moviendo_derecha() -> bool:
	return Input.is_action_pressed(MOVER_DERECHA)

func saltando() -> bool:
	return Input.is_action_just_pressed(SALTAR)

func corriendo() -> bool:
	return Input.is_action_pressed(CORRER)

func disparando() -> bool:
	return Input.is_action_pressed(DISPARAR)

func apuntando() -> bool:
	return Input.is_action_pressed(APUNTAR)

func recargando() -> bool:
	return Input.is_action_just_pressed(RECARGAR)

func obteniendo_vector_movimiento() -> Vector2:
	return Input.get_vector(
		MOVER_IZQUIERDA,
		MOVER_DERECHA,
		MOVER_ADELANTE,
		MOVER_ATRAS
	)


func _obtener_todas_acciones() -> Array[String]:
	return [
		MOVER_ADELANTE, MOVER_ATRAS, MOVER_IZQUIERDA, MOVER_DERECHA,
		SALTAR, CORRER, DISPARAR, APUNTAR, RECARGAR, INVENTARIO, PAUSA
	]
