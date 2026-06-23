extends Node

class_name EnemyMovement

# =============================================
# ENEMY MOVEMENT - Movimiento del enemigo
# =============================================

const VELOCIDAD_PATRULLA: float = 2.0
const VELOCIDAD_PERSECUCION: float = 5.0
const GRAVEDAD: float = 9.8

var cuerpo: CharacterBody3D
var ia: EnemyAI


func _ready() -> void:
	cuerpo = get_parent().get_parent()
	ia = get_parent().get_node("IA")


func procesar(delta: float) -> void:
	_aplicar_gravedad(delta)
	_mover_hacia_destino(delta)
	cuerpo.move_and_slide()


func _aplicar_gravedad(delta: float) -> void:
	if not cuerpo.is_on_floor():
		cuerpo.velocity.y -= GRAVEDAD * delta


func _mover_hacia_destino(delta: float) -> void:
	var destino = ia.obtener_destino()
	var direccion = (destino - cuerpo.global_position)
	direccion.y = 0
	direccion = direccion.normalized()

	var velocidad = VELOCIDAD_PATRULLA
	if ia.estado_actual == EnemyAI.Estado.PERSIGUIENDO:
		velocidad = VELOCIDAD_PERSECUCION
	elif ia.estado_actual == EnemyAI.Estado.ATACANDO:
		velocidad = 0.0

	cuerpo.velocity.x = direccion.x * velocidad
	cuerpo.velocity.z = direccion.z * velocidad

	# Rota hacia el destino
	if direccion.length() > 0.1:
		var angulo = atan2(direccion.x, direccion.z)
		cuerpo.rotation.y = lerp_angle(cuerpo.rotation.y, angulo, 0.1)
