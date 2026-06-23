extends Node

class_name PlayerHealth

# =============================================
# PLAYER HEALTH - Sistema de vida
# =============================================

signal vida_cambiada(vida_actual: int, vida_maxima: int)
signal sin_vida
signal daño_recibido(cantidad: int)
signal vida_regenerada(cantidad: int)

const VIDA_MAXIMA: int = 100
const TIEMPO_REGEN: float = 5.0
const CANTIDAD_REGEN: int = 2

var vida_actual: int = VIDA_MAXIMA
var puede_regenerar: bool = false
var timer_regen: float = 0.0
var esta_vivo: bool = true


func _ready() -> void:
	vida_actual = VIDA_MAXIMA


func _process(delta: float) -> void:
	if esta_vivo and puede_regenerar:
		_procesar_regeneracion(delta)


func recibir_daño(cantidad: int, origen: Node = null) -> void:
	if not esta_vivo:
		return

	vida_actual = max(0, vida_actual - cantidad)
	puede_regenerar = false
	timer_regen = 0.0

	emit_signal("daño_recibido", cantidad)
	emit_signal("vida_cambiada", vida_actual, VIDA_MAXIMA)

	if vida_actual <= 0:
		_morir()


func curar(cantidad: int) -> void:
	if not esta_vivo:
		return

	vida_actual = min(VIDA_MAXIMA, vida_actual + cantidad)
	emit_signal("vida_regenerada", cantidad)
	emit_signal("vida_cambiada", vida_actual, VIDA_MAXIMA)


func _procesar_regeneracion(delta: float) -> void:
	timer_regen += delta
	if timer_regen >= TIEMPO_REGEN:
		if vida_actual < VIDA_MAXIMA:
			curar(CANTIDAD_REGEN)
		timer_regen = 0.0


func _morir() -> void:
	esta_vivo = false
	puede_regenerar = false
	emit_signal("sin_vida")


func activar_regeneracion() -> void:
	puede_regenerar = true


func obtener_porcentaje_vida() -> float:
	return float(vida_actual) / float(VIDA_MAXIMA)
