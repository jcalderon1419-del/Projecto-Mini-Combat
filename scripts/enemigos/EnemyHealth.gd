extends Node

class_name EnemyHealth

# =============================================
# ENEMY HEALTH - Vida del enemigo
# =============================================

signal vida_cambiada(actual: int, maxima: int)
signal sin_vida
signal daño_recibido(cantidad: int)

@export var vida_maxima: int = 100

var vida_actual: int = 0
var esta_vivo: bool = true


func _ready() -> void:
	vida_actual = vida_maxima


func recibir_daño(cantidad: int, atacante: Node = null) -> void:
	if not esta_vivo:
		return

	vida_actual = max(0, vida_actual - cantidad)
	emit_signal("daño_recibido", cantidad)
	emit_signal("vida_cambiada", vida_actual, vida_maxima)
	print("Enemigo recibió daño: ", cantidad, " - Vida: ", vida_actual)

	if vida_actual <= 0:
		_morir()


func _morir() -> void:
	esta_vivo = false
	emit_signal("sin_vida")
	print("Enemigo eliminado")


func obtener_porcentaje() -> float:
	return float(vida_actual) / float(vida_maxima)
