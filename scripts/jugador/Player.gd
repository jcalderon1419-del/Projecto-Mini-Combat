extends CharacterBody3D

class_name Player

# =============================================
# PLAYER - Nodo principal del jugador
# Coordina todos los componentes
# =============================================

signal jugador_listo
signal jugador_muerto

# ID del jugador (útil para multijugador)
var id_jugador: int = 0
var es_local: bool = true

# Referencias a componentes
@onready var movimiento: PlayerMovement = $Componentes/Movimiento
@onready var camara: PlayerCamera = $CamaraRig/Camera3D
@onready var salud: PlayerHealth = $Componentes/Salud
@onready var stats: PlayerStats = $Componentes/Stats
@onready var punto_disparo: Marker3D = $PuntoDisparo


func _ready() -> void:
	_conectar_señales()
	GameManager.instancia.registrar_jugador(id_jugador, self)
	emit_signal("jugador_listo")
	print("Jugador ", id_jugador, " listo")


func _physics_process(delta: float) -> void:
	if not es_local:
		return
	movimiento.procesar(delta)


func _conectar_señales() -> void:
	salud.sin_vida.connect(_en_muerte)


func _en_muerte() -> void:
	emit_signal("jugador_muerto")
	set_physics_process(false)
	print("Jugador muerto")


func obtener_posicion() -> Vector3:
	return global_position


func obtener_direccion_camara() -> Vector3:
	return -camara.global_transform.basis.z
