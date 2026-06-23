extends Node

class_name EnemyAI

# =============================================
# ENEMY AI - Inteligencia artificial
# Estados: Patrullar, Perseguir, Atacar
# =============================================

signal estado_cambiado(nuevo_estado: String)

enum Estado {
	PATRULLANDO,
	PERSIGUIENDO,
	ATACANDO,
	MUERTO
}

var estado_actual: Estado = Estado.PATRULLANDO
var objetivo: CharacterBody3D = null
var cuerpo: CharacterBody3D

# Distancias de comportamiento
const DISTANCIA_ATAQUE: float = 3.0
const DISTANCIA_PERSECUCION: float = 20.0

var timer_patrulla: float = 0.0
var punto_patrulla: Vector3 = Vector3.ZERO


func _ready() -> void:
	cuerpo = get_parent().get_parent()
	_elegir_punto_patrulla()


func procesar(delta: float) -> void:
	match estado_actual:
		Estado.PATRULLANDO:
			_procesar_patrulla(delta)
		Estado.PERSIGUIENDO:
			_procesar_persecucion(delta)
		Estado.ATACANDO:
			_procesar_ataque(delta)


func establecer_objetivo(jugador: CharacterBody3D) -> void:
	objetivo = jugador
	_cambiar_estado(Estado.PERSIGUIENDO)


func perder_objetivo() -> void:
	objetivo = null
	_cambiar_estado(Estado.PATRULLANDO)


# ---- ESTADOS ----

func _procesar_patrulla(delta: float) -> void:
	timer_patrulla -= delta
	if timer_patrulla <= 0:
		_elegir_punto_patrulla()

	var distancia = cuerpo.global_position.distance_to(punto_patrulla)
	if distancia < 1.0:
		_elegir_punto_patrulla()


func _procesar_persecucion(delta: float) -> void:
	if objetivo == null:
		_cambiar_estado(Estado.PATRULLANDO)
		return

	var distancia = cuerpo.global_position.distance_to(objetivo.global_position)

	if distancia <= DISTANCIA_ATAQUE:
		_cambiar_estado(Estado.ATACANDO)
	elif distancia > DISTANCIA_PERSECUCION:
		perder_objetivo()


func _procesar_ataque(delta: float) -> void:
	if objetivo == null:
		_cambiar_estado(Estado.PATRULLANDO)
		return

	var distancia = cuerpo.global_position.distance_to(objetivo.global_position)
	if distancia > DISTANCIA_ATAQUE:
		_cambiar_estado(Estado.PERSIGUIENDO)


func _cambiar_estado(nuevo: Estado) -> void:
	estado_actual = nuevo
	var nombres = ["Patrullando", "Persiguiendo", "Atacando", "Muerto"]
	emit_signal("estado_cambiado", nombres[nuevo])


func _elegir_punto_patrulla() -> void:
	punto_patrulla = cuerpo.global_position + Vector3(
		randf_range(-10, 10),
		0,
		randf_range(-10, 10)
	)
	timer_patrulla = randf_range(2.0, 5.0)


func obtener_destino() -> Vector3:
	match estado_actual:
		Estado.PERSIGUIENDO, Estado.ATACANDO:
			if objetivo:
				return objetivo.global_position
		_:
			return punto_patrulla
	return punto_patrulla
