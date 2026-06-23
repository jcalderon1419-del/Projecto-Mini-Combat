extends Node3D

class_name WeaponBase

# =============================================
# WEAPON BASE - Clase padre de todas las armas
# Pistol, Rifle, Shotgun heredan de aquí
# =============================================

signal arma_disparada(posicion: Vector3, direccion: Vector3)
signal arma_recargada
signal municion_cambiada(actual: int, total: int)
signal arma_equipada(nombre_arma: String)

# Datos del arma
@export var nombre_arma: String = "Arma Base"
@export var daño: int = 10
@export var cadencia: float = 1.0        # Disparos por segundo
@export var municion_cargador: int = 30  # Balas en el cargador
@export var municion_total: int = 120    # Balas totales
@export var tiempo_recarga: float = 2.0
@export var alcance: float = 100.0
@export var retroceso: float = 0.5

# Estado del arma
var municion_actual: int = 0
var municion_reserva: int = 0
var esta_recargando: bool = false
var puede_disparar: bool = true
var esta_equipada: bool = false

# Temporizadores
var timer_cadencia: float = 0.0
var timer_recarga: float = 0.0

# Referencia al jugador
var jugador: CharacterBody3D
var camara: Camera3D
var punto_disparo: Marker3D


func _ready() -> void:
	municion_actual = municion_cargador
	municion_reserva = municion_total
	_configurar_referencias()


func _process(delta: float) -> void:
	_procesar_timers(delta)


func _configurar_referencias() -> void:
	# Sube por el árbol: Arma → Armas → Player
	jugador = get_parent().get_parent() as CharacterBody3D
	if jugador:
		camara = jugador.get_node("CamaraRig/Camera3D")
		punto_disparo = jugador.get_node("PuntoDisparo")


# ---- MÉTODOS PRINCIPALES ----

func equipar() -> void:
	esta_equipada = true
	visible = true
	emit_signal("arma_equipada", nombre_arma)
	emit_signal("municion_cambiada", municion_actual, municion_reserva)


func desequipar() -> void:
	esta_equipada = false
	visible = false
	esta_recargando = false


func intentar_disparar() -> void:
	if not puede_disparar or esta_recargando:
		return
	if municion_actual <= 0:
		recargar()
		return
	disparar()


func disparar() -> void:
	municion_actual -= 1
	puede_disparar = false
	timer_cadencia = 1.0 / cadencia

	var origen = camara.global_position
	var direccion = -camara.global_transform.basis.z

	emit_signal("arma_disparada", origen, direccion)
	emit_signal("municion_cambiada", municion_actual, municion_reserva)

	_aplicar_retroceso()
	_calcular_impacto(origen, direccion)


func recargar() -> void:
	if esta_recargando or municion_reserva <= 0:
		return
	if municion_actual == municion_cargador:
		return

	esta_recargando = true
	timer_recarga = tiempo_recarga


func _calcular_impacto(origen: Vector3, direccion: Vector3) -> void:
	var espacio = get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(
		origen,
		origen + direccion * alcance
	)
	query.exclude = [jugador]

	var resultado = espacio.intersect_ray(query)
	if resultado:
		DamageSystem.instancia.aplicar_daño(
			resultado.collider,
			daño,
			resultado.position,
			jugador
		)


func _aplicar_retroceso() -> void:
	if camara:
		camara.rotation_degrees.x -= retroceso


func _procesar_timers(delta: float) -> void:
	# Timer cadencia
	if not puede_disparar:
		timer_cadencia -= delta
		if timer_cadencia <= 0:
			puede_disparar = true

	# Timer recarga
	if esta_recargando:
		timer_recarga -= delta
		if timer_recarga <= 0:
			_completar_recarga()


func _completar_recarga() -> void:
	var balas_necesarias = municion_cargador - municion_actual
	var balas_disponibles = min(balas_necesarias, municion_reserva)

	municion_actual += balas_disponibles
	municion_reserva -= balas_disponibles
	esta_recargando = false

	emit_signal("arma_recargada")
	emit_signal("municion_cambiada", municion_actual, municion_reserva)


func agregar_municion(cantidad: int) -> void:
	municion_reserva = min(municion_reserva + cantidad, municion_total)
	emit_signal("municion_cambiada", municion_actual, municion_reserva)
