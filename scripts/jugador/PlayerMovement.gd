extends Node

class_name PlayerMovement

# =============================================
# PLAYER MOVEMENT - Movimiento del jugador
# Caminar, correr, saltar
# =============================================

# Velocidades
const VELOCIDAD_CAMINAR: float = 5.0
const VELOCIDAD_CORRER: float = 9.0
const VELOCIDAD_AGACHADO: float = 2.5
const FUERZA_SALTO: float = 5.0
const GRAVEDAD: float = 9.8

# Estado actual
var velocidad_actual: float = VELOCIDAD_CAMINAR
var esta_en_suelo: bool = false
var esta_corriendo: bool = false
var esta_agachado: bool = false

# Referencia al cuerpo principal
var cuerpo: CharacterBody3D


func _ready() -> void:
	cuerpo = get_parent().get_parent() as CharacterBody3D


func procesar(delta: float) -> void:
	_aplicar_gravedad(delta)
	_procesar_salto()
	_procesar_movimiento(delta)
	cuerpo.move_and_slide()


func _aplicar_gravedad(delta: float) -> void:
	esta_en_suelo = cuerpo.is_on_floor()
	if not esta_en_suelo:
		cuerpo.velocity.y -= GRAVEDAD * delta


func _procesar_salto() -> void:
	if InputManager.instancia.saltando() and esta_en_suelo:
		cuerpo.velocity.y = FUERZA_SALTO


func _procesar_movimiento(delta: float) -> void:
	esta_corriendo = InputManager.instancia.corriendo() and esta_en_suelo
	esta_agachado = Input.is_action_pressed("agacharse")

	if esta_agachado:
		velocidad_actual = VELOCIDAD_AGACHADO
	elif esta_corriendo:
		velocidad_actual = VELOCIDAD_CORRER
	else:
		velocidad_actual = VELOCIDAD_CAMINAR

	var vector_input = InputManager.instancia.obteniendo_vector_movimiento()
	var direccion = (
		cuerpo.transform.basis * Vector3(vector_input.x, 0, vector_input.y)
	).normalized()

	if direccion.length() > 0:
		cuerpo.velocity.x = direccion.x * velocidad_actual
		cuerpo.velocity.z = direccion.z * velocidad_actual
	else:
		cuerpo.velocity.x = move_toward(cuerpo.velocity.x, 0, velocidad_actual)
		cuerpo.velocity.z = move_toward(cuerpo.velocity.z, 0, velocidad_actual)
